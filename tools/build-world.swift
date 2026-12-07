// Builds the world map's cell data from a World Orogen export.
//
//   swiftc -O tools/build-world.swift -o /tmp/build-world
//   /tmp/build-world <folder of the unzipped Orogen export> world/cells-f180.bin
//
// The grid is the same geodesic grid the app builds (frequency 180: 324,002 cells, 12 of them pentagons). Its cell
// numbering is integer-only, so this file and the app agree on every cell's index. The code here must stay in step
// with buildGrid() in index.html.
//
// Every pixel of the 8192 × 4096 maps is assigned to its nearest cell, and each layer is averaged (or its most common
// category taken) over the pixels of the cell, weighted by area. Land layers use only land pixels, sea layers only sea
// pixels. The data is then fitted to the hexes:
//   - a cell is land when at least half of it is land, and every island of 150 km² or more keeps at least one hex;
//   - rivers are traced on the hexes: every land cell drains downhill to the sea (depressions are filled), runoff is
//     accumulated, and the source's rivers mark which channels are rivers, joined downstream so none breaks off;
//   - open sea far from land is stored at a coarser level (frequency 45) to save space: a cell there takes the value
//     of the nearest coarse cell.
// The output is a small header (JSON: the layers, their scales and categories) and a deflate-compressed payload.

import Foundation
import ImageIO
import CoreGraphics

let D = Double.pi / 180
let F_FINE = 180, F_COARSE = 45, NEAR_SEA = 3, RESCUE_KM2 = 150.0   // islands at least this big keep a hex

// MARK: - the geodesic grid (mirror of buildGrid in index.html)

struct Ico { var V: [[Double]]; var F: [[Int]]; var E: [[Int]]; var EID: [Int] }
let ICO: Ico = {
  var V: [[Double]] = [[0, 0, 1]]; let a = atan(0.5)
  for i in 0..<5 { let lo = Double(i * 72) * D; V.append([cos(a) * cos(lo), cos(a) * sin(lo), sin(a)]) }
  for i in 0..<5 { let lo = Double(i * 72 + 36) * D; V.append([cos(a) * cos(lo), cos(a) * sin(lo), -sin(a)]) }
  V.append([0, 0, -1])
  var F: [[Int]] = []
  for i in 0..<5 {
    let u = 1 + i, u2 = 1 + (i + 1) % 5, l = 6 + i, l2 = 6 + (i + 1) % 5
    F.append([0, u, u2]); F.append([u, l, u2]); F.append([u2, l, l2]); F.append([11, l2, l])
  }
  var E: [[Int]] = [], EID = [Int](repeating: -1, count: 144)
  for f in F { for (p, q) in [(f[0], f[1]), (f[1], f[2]), (f[2], f[0])] {
    let a2 = min(p, q), b2 = max(p, q)
    if EID[a2 * 12 + b2] < 0 { EID[a2 * 12 + b2] = E.count; E.append([a2, b2]) }
  } }
  return Ico(V: V, F: F, E: E, EID: EID)
}()

func slerp(_ a: [Double], _ b: [Double], _ t: Double) -> [Double] {
  let d = min(1, max(-1, a[0] * b[0] + a[1] * b[1] + a[2] * b[2])), w = acos(d), s = sin(w)
  if s < 1e-12 { return a }
  let ka = sin((1 - t) * w) / s, kb = sin(t * w) / s
  return [ka * a[0] + kb * b[0], ka * a[1] + kb * b[1], ka * a[2] + kb * b[2]]
}
func interior(_ A: [Double], _ B: [Double], _ C: [Double], _ u: Double, _ v: Double, _ w: Double) -> [Double] {
  var x = 0.0, y = 0.0, z = 0.0
  var P = slerp(slerp(A, B, v / (u + v)), C, w); x += P[0]; y += P[1]; z += P[2]
  P = slerp(slerp(B, C, w / (v + w)), A, u); x += P[0]; y += P[1]; z += P[2]
  P = slerp(slerp(C, A, u / (w + u)), B, v); x += P[0]; y += P[1]; z += P[2]
  let l = (x * x + y * y + z * z).squareRoot(); return [x / l, y / l, z / l]
}

final class Grid {
  let f: Int, N: Int
  var P: [Double] = []       // cell centres, x y z
  var cnt: [UInt8] = []
  var nb: [Int32] = []       // up to 6 neighbours per cell, −1 for a pentagon's sixth
  init(_ f: Int) {
    self.f = f; N = 10 * f * f + 2
    let T = 20 * f * f, IV = ICO.V, IF = ICO.F
    P = [Double](repeating: 0, count: N * 3)
    for i in 0..<12 { P[i * 3] = IV[i][0]; P[i * 3 + 1] = IV[i][1]; P[i * 3 + 2] = IV[i][2] }
    let eB = 12, iB = 12 + 30 * (f - 1), per = (f - 1) * (f - 2) / 2
    for (e, ab) in ICO.E.enumerated() where f > 1 {
      for k in 1..<f { let p = slerp(IV[ab[0]], IV[ab[1]], Double(k) / Double(f)); let o = (eB + e * (f - 1) + k - 1) * 3; P[o] = p[0]; P[o + 1] = p[1]; P[o + 2] = p[2] }
    }
    var rowOff = [Int](repeating: 0, count: f + 1)
    do { var acc = 0; if f >= 3 { for i in 1...(f - 2) { rowOff[i] = acc; acc += f - 1 - i } } }
    let EID = ICO.EID
    func ev(_ a: Int, _ b: Int, _ k: Int) -> Int { let e = EID[a < b ? a * 12 + b : b * 12 + a]; return eB + e * (f - 1) + (a < b ? k : f - k) - 1 }
    func vid(_ fi: Int, _ i: Int, _ j: Int) -> Int {
      let F = IF[fi]
      if i == 0 && j == 0 { return F[0] }; if i == f { return F[1] }; if j == f { return F[2] }
      if j == 0 { return ev(F[0], F[1], i) }; if i == 0 { return ev(F[0], F[2], j) }; if i + j == f { return ev(F[1], F[2], j) }
      return iB + fi * per + rowOff[i] + j - 1
    }
    if f >= 3 { for fi in 0..<20 {
      let a = IF[fi][0], b = IF[fi][1], c = IF[fi][2]
      for i in 1...(f - 2) where f - 1 - i >= 1 { for j in 1...(f - 1 - i) {
        let p = interior(IV[a], IV[b], IV[c], Double(f - i - j) / Double(f), Double(i) / Double(f), Double(j) / Double(f))
        let o = (iB + fi * per + rowOff[i] + j - 1) * 3; P[o] = p[0]; P[o + 1] = p[1]; P[o + 2] = p[2]
      } }
    } }
    cnt = [UInt8](repeating: 0, count: N)
    var ring = [Int32](repeating: 0, count: N * 6), TV = [Int32](repeating: 0, count: T * 3)
    var t = 0
    func addT(_ a: Int, _ b: Int, _ c: Int) {
      TV[t * 3] = Int32(a); TV[t * 3 + 1] = Int32(b); TV[t * 3 + 2] = Int32(c)
      ring[a * 6 + Int(cnt[a])] = Int32(t); cnt[a] += 1; ring[b * 6 + Int(cnt[b])] = Int32(t); cnt[b] += 1; ring[c * 6 + Int(cnt[c])] = Int32(t); cnt[c] += 1; t += 1
    }
    for fi in 0..<20 { for i in 0..<f { for j in 0..<(f - i) {
      addT(vid(fi, i, j), vid(fi, i + 1, j), vid(fi, i, j + 1))
      if i + j <= f - 2 { addT(vid(fi, i + 1, j), vid(fi, i + 1, j + 1), vid(fi, i, j + 1)) }
    } } }
    nb = [Int32](repeating: -1, count: N * 6)
    for v in 0..<N {
      var nn = 0
      for k in 0..<Int(cnt[v]) { let tt = Int(ring[v * 6 + k]); for q in 0..<3 {
        let w = TV[tt * 3 + q]; if Int(w) == v { continue }
        var seen = false; for r in 0..<nn where nb[v * 6 + r] == w { seen = true; break }
        if !seen && nn < 6 { nb[v * 6 + nn] = w; nn += 1 }
      } }
    }
  }
  // greedy walk across neighbours to the cell nearest a point
  func nearest(_ x: Double, _ y: Double, _ z: Double, from start: Int) -> Int {
    var v = start, best = P[v * 3] * x + P[v * 3 + 1] * y + P[v * 3 + 2] * z
    while true {
      var nxt = -1
      for k in 0..<Int(cnt[v]) { let w = Int(nb[v * 6 + k]); let d = P[w * 3] * x + P[w * 3 + 1] * y + P[w * 3 + 2] * z; if d > best { best = d; nxt = w } }
      if nxt < 0 { return v }; v = nxt
    }
  }
  func lat(_ v: Int) -> Double { asin(max(-1, min(1, P[v * 3 + 2]))) / D }
}

// MARK: - images

let W = 8192, H = 4096, NPX = W * H
struct Raster { let bits: Int; let data: [UInt16] }   // one value per pixel (8-bit images keep 0–255)
func loadGray(_ path: String) -> Raster {
  guard let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil),
        let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { fatalError("Cannot read \(path)") }
  precondition(img.width == W && img.height == H, "\(path) is \(img.width)×\(img.height), expected \(W)×\(H)")
  let raw = img.dataProvider!.data! as Data, bpr = img.bytesPerRow, bpc = img.bitsPerComponent, bpp = img.bitsPerPixel / 8
  let little = (img.bitmapInfo.rawValue & CGBitmapInfo.byteOrderMask.rawValue) == CGBitmapInfo.byteOrder16Little.rawValue
  var out = [UInt16](repeating: 0, count: NPX)
  raw.withUnsafeBytes { (p: UnsafeRawBufferPointer) in
    let b = p.bindMemory(to: UInt8.self)
    for y in 0..<H { let row = y * bpr; for x in 0..<W {
      let o = row + x * bpp
      out[y * W + x] = bpc == 16 ? (little ? UInt16(b[o]) | UInt16(b[o + 1]) << 8 : UInt16(b[o]) << 8 | UInt16(b[o + 1])) : UInt16(b[o])
    } }
  }
  return Raster(bits: bpc, data: out)
}
func loadRGBA(_ path: String) -> [UInt32] {
  guard let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil),
        let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { fatalError("Cannot read \(path)") }
  let raw = img.dataProvider!.data! as Data, bpr = img.bytesPerRow, bpp = img.bitsPerPixel / 8
  var out = [UInt32](repeating: 0, count: NPX)
  raw.withUnsafeBytes { (p: UnsafeRawBufferPointer) in
    let b = p.bindMemory(to: UInt8.self)
    for y in 0..<H { for x in 0..<W { let o = y * bpr + x * bpp; out[y * W + x] = UInt32(b[o]) << 24 | UInt32(b[o + 1]) << 16 | UInt32(b[o + 2]) << 8 | UInt32(b[o + 3]) } }
  }
  return out
}

// MARK: - layers

enum Domain: String { case land, sea, both }
enum Agg { case mean, cat(Int), res, peak, relief }
struct Layer {
  let id: String, name: String, group: String, file: String
  let srcLo: Double, srcHi: Double          // the source's scale
  let domain: Domain, agg: Agg
  let bits: Int, lo: Double, hi: Double     // stored scale: codes 0…top, 8 bits when top ≤ 255
  var top: Int = 0
  let unit: String
  var cats: [String] = []
  init(id: String, name: String, group: String, file: String, srcLo: Double, srcHi: Double, domain: Domain, agg: Agg, bits: Int, lo: Double, hi: Double, unit: String, top bitsIn: Int, cats: [String]) {
    self.id = id; self.name = name; self.group = group; self.file = file; self.srcLo = srcLo; self.srcHi = srcHi; self.domain = domain; self.agg = agg
    self.lo = lo; self.hi = hi; self.unit = unit; self.cats = cats
    if case .res = agg { top = 15 } else if case .cat = agg { top = 255 } else { top = TOPS[id] ?? (bitsIn == 16 ? 65535 : 255) }
    self.bits = top > 255 ? 16 : 8
  }
}
func L(_ id: String, _ name: String, _ group: String, _ file: String, _ sLo: Double, _ sHi: Double, _ dom: Domain, _ agg: Agg, _ bits: Int, _ lo: Double, _ hi: Double, _ unit: String, _ cats: [String] = []) -> Layer {
  Layer(id: id, name: name, group: group, file: file, srcLo: sLo, srcHi: sHi, domain: dom, agg: agg, bits: bits, lo: lo, hi: hi, unit: unit, top: bits, cats: cats)
}
// precision: as many steps as the data needs at hex scale, which compresses far better than full 8 or 16 bits
let TOPS: [String: Int] = ["elev": 2000, "peak": 2000, "relief": 255, "precip": 1000, "people": 1000, "temp": 255,
  "farmWatered": 100, "farmRain": 100, "soil": 100, "snow": 100, "icesheet": 100, "seaice": 100, "lake": 100]
let KOPPEN = ["Ocean", "Tropical rainforest (Af)", "Tropical monsoon (Am)", "Tropical savanna (Aw)", "Hot desert (BWh)", "Cold desert (BWk)", "Hot steppe (BSh)", "Cold steppe (BSk)", "Humid subtropical (Cfa)", "Oceanic (Cfb)", "Subpolar oceanic (Cfc)", "Hot-summer Mediterranean (Csa)", "Warm-summer Mediterranean (Csb)", "Cold-summer Mediterranean (Csc)", "Humid subtropical, monsoon (Cwa)", "Subtropical highland (Cwb)", "Cold subtropical highland (Cwc)", "Hot-summer continental (Dfa)", "Warm-summer continental (Dfb)", "Subarctic (Dfc)", "Extremely cold subarctic (Dfd)", "Hot-summer continental, dry summer (Dsa)", "Warm-summer continental, dry summer (Dsb)", "Subarctic, dry summer (Dsc)", "Extremely cold subarctic, dry summer (Dsd)", "Hot-summer continental, monsoon (Dwa)", "Warm-summer continental, monsoon (Dwb)", "Subarctic, monsoon (Dwc)", "Extremely cold subarctic, monsoon (Dwd)", "Tundra (ET)", "Ice cap (EF)"]
let ROCKS = ["Sea", "Young sediment", "Sandstone", "Shale & mudstone", "Limestone", "Salt & gypsum", "Basalt", "Andesite & rhyolite", "Granite", "Slate & schist", "Gneiss", "Shield granite-gneiss", "Greenstone", "Ophiolite & mélange"]
let STAPLES = ["Nothing", "Paddy grains", "Cool-season grains", "Warm-season grains", "Roots & tubers", "Livestock", "Fish", "Wild foods"]
let LIFE = ["Uninhabited", "Farming", "Herding", "Gathering"]

var LAYERS: [Layer] = [
  L("elev", "Elevation", "Terrain", "heightmap", -11000, 9000, .both, .mean, 16, -11000, 9000, "m"),
  L("peak", "Highest point", "Terrain", "heightmap", -11000, 9000, .land, .peak, 16, -11000, 9000, "m"),
  L("relief", "Relief", "Terrain", "heightmap", -11000, 9000, .land, .relief, 8, 0, 6375, "m"),
  L("rock", "Rock", "Terrain", "rocks-index-data", 0, 255, .land, .cat(ROCKS.count), 8, 0, 255, "", ROCKS),
  L("koppen", "Climate zone", "Climate", "koppen-index-data", 0, 255, .land, .cat(KOPPEN.count), 8, 0, 255, "", KOPPEN),
  L("temp", "Temperature", "Climate", "temperature-year-data", -60, 60, .both, .mean, 8, -60, 67.5, "°C"),
  L("trange", "Temperature range", "Climate", "tempRange-data", 0, 80, .land, .mean, 8, 0, 80, "°C"),
  L("precip", "Precipitation", "Climate", "precip-year-data", 0, 1000, .both, .mean, 16, 0, 1000, "mm/month"),
  L("rainseason", "Rain seasonality", "Climate", "rainSeason-data", 0, 1.5, .land, .mean, 8, 0, 1.5, ""),
  L("aridity", "Aridity (P/PET)", "Climate", "aridity-data", 0, 5, .land, .mean, 8, 0, 5, ""),
  L("growing", "Growing season", "Climate", "growing-data", 0, 12, .land, .mean, 8, 0, 12, "months"),
  L("rainshadow", "Rain shadow", "Climate", "rainShadow-year-data", 0, 4, .land, .mean, 8, 0, 4, "×"),
  L("snow", "Snow cover", "Climate", "ice-year-snow-data", 0, 1, .land, .mean, 8, 0, 1, ""),
  L("icesheet", "Ice sheet", "Climate", "ice-year-ice-sheet-data", 0, 1, .land, .mean, 8, 0, 1, ""),
  L("pressure", "Sea-level pressure", "Climate", "pressure-year-data", 950, 1050, .both, .mean, 8, 950, 1050, "hPa"),
  L("wind", "Wind speed", "Climate", "wind-year-speed-data", 0, 40, .both, .mean, 8, 0, 40, "m/s"),
  L("windu", "Wind, eastward", "Climate", "wind-year-u-data", -40, 40, .both, .mean, 8, -40, 40, "m/s"),
  L("windv", "Wind, northward", "Climate", "wind-year-v-data", -40, 40, .both, .mean, 8, -40, 40, "m/s"),
  L("seaice", "Sea ice", "Sea", "ice-year-sea-ice-data", 0, 1, .sea, .mean, 8, 0, 1, ""),
  L("sst", "Sea warmth (against latitude)", "Sea", "currents-year-warmth-data", -10, 10, .sea, .mean, 8, -10, 10, "°C"),
  L("curu", "Current, eastward", "Sea", "currents-year-u-data", -3, 3, .sea, .mean, 8, -3, 3, "m/s"),
  L("curv", "Current, northward", "Sea", "currents-year-v-data", -3, 3, .sea, .mean, 8, -3, 3, "m/s"),
  L("upwelling", "Upwelling", "Sea", "upwelling-year-data", 0, 5, .sea, .mean, 8, 0, 5, "m/day"),
  L("farmWatered", "Farmland, watered", "Food and people", "farmLand-watered-data", 0, 1, .land, .mean, 8, 0, 1, ""),
  L("farmRain", "Farmland, rain alone", "Food and people", "farmLand-rain-data", 0, 1, .land, .mean, 8, 0, 1, ""),
  L("soil", "Soil fertility", "Food and people", "farmSoil-data", 0, 1, .land, .mean, 8, 0, 1, ""),
  L("seasonWatered", "Crop season, watered", "Food and people", "farmSeason-watered-data", 0, 12, .land, .mean, 8, 0, 12, "months"),
  L("seasonRain", "Crop season, rain alone", "Food and people", "farmSeason-rain-data", 0, 12, .land, .mean, 8, 0, 12, "months"),
  L("staple", "Staple food", "Food and people", "farmStaple-index-data", 0, 255, .land, .cat(STAPLES.count), 8, 0, 255, "", STAPLES),
  L("life", "Way of life", "Food and people", "farmLife-index-data", 0, 255, .land, .cat(LIFE.count), 8, 0, 255, "", LIFE),
  L("people", "People per km²", "Food and people", "farmPeople-data", 0, 1000, .land, .mean, 16, 0, 1000, "/km²"),
]
// resources: richness where present × how much of the hex it covers (a third of the hex counts in full)
let RES: [(String, String, String, String)] = [
  ("iron", "Iron", "Metals", "deposits-iron-data"), ("copper", "Copper", "Metals", "deposits-copper-data"),
  ("tin", "Tin", "Metals", "deposits-tin-data"), ("gold", "Gold", "Metals", "deposits-gold-data"),
  ("silver", "Silver", "Metals", "deposits-silver-data"), ("leadzinc", "Lead and zinc", "Metals", "deposits-lead-zinc-data"),
  ("aluminium", "Aluminium", "Metals", "deposits-aluminium-data"), ("nickel", "Nickel", "Metals", "deposits-nickel-data"),
  ("platinum", "Platinum and chromium", "Metals", "deposits-platinum-data"), ("salt", "Salt", "Metals", "deposits-salt-data"),
  ("wood", "Wood", "Fuel", "deposits-wood-data"), ("peat", "Peat", "Fuel", "deposits-peat-data"),
  ("coalSurface", "Coal near the surface", "Fuel", "age-fuel-coal-data"), ("coal", "Coal", "Fuel", "deposits-coal-data"),
  ("oilgas", "Oil and gas", "Fuel", "deposits-oil-gas-data"),
  ("flint", "Flint and chert", "Stone Age", "age-stone-flint-data"), ("obsidian", "Obsidian", "Stone Age", "age-stone-obsidian-data"),
  ("jade", "Jade", "Stone Age", "age-stone-jade-data"), ("agate", "Agate", "Stone Age", "age-stone-agate-data"),
  ("bitumen", "Bitumen", "Stone Age", "age-stone-bitumen-data"),
  ("bzCopper", "Copper (Bronze Age reach)", "Bronze Age", "age-bronze-copper-data"), ("bzTin", "Tin (Bronze Age reach)", "Bronze Age", "age-bronze-tin-data"),
  ("bzArsenic", "Arsenic (Bronze Age reach)", "Bronze Age", "age-bronze-arsenic-data"), ("bzLeadSilver", "Lead and silver (Bronze Age reach)", "Bronze Age", "age-bronze-lead-silver-data"),
  ("bzGold", "Gold (Bronze Age reach)", "Bronze Age", "age-bronze-gold-data"), ("bzPotential", "Bronze potential", "Bronze Age", "age-bronze-potential-data"),
  ("feIron", "Iron (Iron Age reach)", "Iron Age", "age-iron-iron-data"), ("feCopper", "Copper (Iron Age reach)", "Iron Age", "age-iron-copper-data"),
  ("feTin", "Tin (Iron Age reach)", "Iron Age", "age-iron-tin-data"), ("feLeadZinc", "Lead, zinc and silver (Iron Age reach)", "Iron Age", "age-iron-lead-zinc-data"),
  ("feGold", "Gold (Iron Age reach)", "Iron Age", "age-iron-gold-data"), ("fePotential", "Ironworking potential", "Iron Age", "age-iron-potential-data"),
  ("diamonds", "Diamonds", "Gems", "deposits-diamonds-data"), ("rubySapphire", "Rubies and sapphires", "Gems", "age-gems-ruby-sapphire-data"),
  ("emerald", "Emeralds", "Gems", "age-gems-emerald-data"), ("pegmatite", "Aquamarine, tourmaline, topaz", "Gems", "age-gems-pegmatite-data"),
  ("opal", "Opal", "Gems", "age-gems-opal-data"), ("turquoise", "Turquoise", "Gems", "age-gems-turquoise-data"),
  ("lapis", "Lapis lazuli", "Gems", "age-gems-lapis-data"), ("amethyst", "Amethyst", "Gems", "age-gems-amethyst-data"),
  ("garnet", "Garnet", "Gems", "age-gems-garnet-data"),
  ("limestone", "Limestone", "Building stone", "age-building-limestone-data"), ("sandstone", "Sandstone", "Building stone", "age-building-sandstone-data"),
  ("granite", "Granite and gneiss", "Building stone", "age-building-granite-data"), ("volcanic", "Basalt and tuff", "Building stone", "age-building-volcanic-data"),
  ("marble", "Marble", "Building stone", "age-building-marble-data"), ("slate", "Slate", "Building stone", "age-building-slate-data"),
  ("clay", "Clay", "Building stone", "age-building-clay-data"),
]
for r in RES { LAYERS.append(L(r.0, r.1, "Resources: " + r.2, r.3, 0, 1, .land, .res, 8, 0, 1, "")) }

// MARK: - build

let args = CommandLine.arguments
guard args.count >= 3 else { print("usage: build-world <orogen folder> <output .bin>"); exit(1) }
let dir = args[1], outPath = args[2]
let files = try FileManager.default.contentsOfDirectory(atPath: dir)
func file(_ key: String) -> String {
  guard let f = files.first(where: { $0.hasSuffix("-" + key + ".png") }) else { fatalError("No file for \(key) in \(dir)") }
  return dir + "/" + f
}
let t0 = Date()
func log(_ s: String) { print(String(format: "%6.1fs  ", Date().timeIntervalSince(t0)) + s); fflush(stdout) }

let G = Grid(F_FINE), N = G.N
let GC = Grid(F_COARSE)
log("grids: \(N) cells, coarse \(GC.N)")

// each pixel's cell, and its area weight
var cellOf = [Int32](repeating: 0, count: NPX)
var rowW = [Double](repeating: 0, count: H)
do {
  var start = 0
  for y in 0..<H {
    let lat = (90 - (Double(y) + 0.5) * 180 / Double(H)) * D; rowW[y] = cos(lat)
    let cl = cos(lat), sl = sin(lat); var v = start
    for x in 0..<W {
      let lon = (-180 + (Double(x) + 0.5) * 360 / Double(W)) * D
      v = G.nearest(cl * cos(lon), cl * sin(lon), sl, from: v); cellOf[y * W + x] = Int32(v)
      if x == 0 { start = v }
    }
  }
}
log("pixels assigned to cells")

// land: at least half the hex, and every source landmass keeps a hex
let mask = loadGray(file("landmask")).data
var isLandPx = [Bool](repeating: false, count: NPX)
for i in 0..<NPX { isLandPx[i] = mask[i] > 127 }
var landW = [Double](repeating: 0, count: N), allW = [Double](repeating: 0, count: N)
for y in 0..<H { let w = rowW[y]; for x in 0..<W { let i = y * W + x, c = Int(cellOf[i]); allW[c] += w; if isLandPx[i] { landW[c] += w } } }
var land = [Bool](repeating: false, count: N)
for v in 0..<N { land[v] = landW[v] >= 0.5 * allW[v] }
var landmasses = 0, rescued = 0
do {
  // label landmasses (4-connected, wrapping east–west) with union–find
  var parent = [Int32](repeating: -1, count: NPX)
  func find(_ a: Int) -> Int { var r = a; while parent[r] != Int32(r) { r = Int(parent[r]) }; var c = a; while parent[c] != Int32(r) { let n = Int(parent[c]); parent[c] = Int32(r); c = n }; return r }
  func unite(_ a: Int, _ b: Int) { let ra = find(a), rb = find(b); if ra != rb { if ra < rb { parent[rb] = Int32(ra) } else { parent[ra] = Int32(rb) } } }
  for i in 0..<NPX where isLandPx[i] { parent[i] = Int32(i) }
  for y in 0..<H { for x in 0..<W {
    let i = y * W + x; if !isLandPx[i] { continue }
    let r = y * W + (x + 1) % W; if isLandPx[r] { unite(i, r) }
    if y + 1 < H {
      let d = i + W; if isLandPx[d] { unite(i, d) }
      let dl = (y + 1) * W + (x + W - 1) % W, dr = (y + 1) * W + (x + 1) % W
      if isLandPx[dl] { unite(i, dl) }; if isLandPx[dr] { unite(i, dr) }
    }
  } }
  var hasLand = [Int: Bool]()
  for i in 0..<NPX where isLandPx[i] { let r = find(i); if land[Int(cellOf[i])] { hasLand[r] = true } else if hasLand[r] == nil { hasLand[r] = false } }
  landmasses = hasLand.count
  let missing = Set(hasLand.filter { !$0.value }.map { $0.key })
  var share = [Int: [Int: Double]]()
  for y in 0..<H { let w = rowW[y]; for x in 0..<W { let i = y * W + x; if !isLandPx[i] { continue }; let r = find(i); if missing.contains(r) { share[r, default: [:]][Int(cellOf[i]), default: 0] += w } } }
  let pxKm2 = (2 * Double.pi * 6371 / Double(W)) * (Double.pi * 6371 / Double(H))
  for (_, cells) in share where cells.values.reduce(0, +) * pxKm2 >= RESCUE_KM2 { if let best = cells.max(by: { $0.value < $1.value }) { if !land[best.key] { land[best.key] = true; rescued += 1 } } }
}
let landCount = land.filter { $0 }.count
log("land: \(landCount) hexes; \(landmasses) landmasses in the source (8-connected), \(rescued) islands of \(Int(RESCUE_KM2)) km² or more given a hex")

// near sea: within NEAR_SEA hexes of land; the rest is far sea, stored at the coarse level
var seaDist = [Int](repeating: Int.max, count: N)
do {
  var q = [Int](); q.reserveCapacity(N)
  for v in 0..<N where land[v] { seaDist[v] = 0; q.append(v) }
  var h = 0
  while h < q.count { let v = q[h]; h += 1; if seaDist[v] >= NEAR_SEA { continue }
    for k in 0..<Int(G.cnt[v]) { let w = Int(G.nb[v * 6 + k]); if seaDist[w] == Int.max { seaDist[w] = seaDist[v] + 1; q.append(w) } } }
}
var nearSea = [Int](), farSea = [Int](), landCells = [Int]()
for v in 0..<N { if land[v] { landCells.append(v) } else if seaDist[v] <= NEAR_SEA { nearSea.append(v) } else { farSea.append(v) } }
var coarseOf = [Int](repeating: -1, count: N)
do {
  var c = 0
  for v in farSea { c = GC.nearest(G.P[v * 3], G.P[v * 3 + 1], G.P[v * 3 + 2], from: c); coarseOf[v] = c }
}
var coarseUsed = [Bool](repeating: false, count: GC.N)
for v in farSea { coarseUsed[coarseOf[v]] = true }
let coarseCells = (0..<GC.N).filter { coarseUsed[$0] }
var coarseRank = [Int](repeating: -1, count: GC.N); for (i, c) in coarseCells.enumerated() { coarseRank[c] = i }
log("sea: \(nearSea.count) near land, \(farSea.count) far, stored as \(coarseCells.count) coarse cells")

// per-cell values for every layer (as Double in the layer's real units)
func aggregate(_ layer: Layer, _ r: Raster) -> [Double] {
  let top = Double(r.bits == 16 ? 65535 : 255)
  func real(_ g: UInt16) -> Double { layer.srcLo + Double(g) / top * (layer.srcHi - layer.srcLo) }
  var out = [Double](repeating: 0, count: N)
  switch layer.agg {
  case .cat(let K):
    var counts = [Float](repeating: 0, count: N * K)
    for y in 0..<H { let w = Float(rowW[y]); for x in 0..<W { let i = y * W + x; let c = Int(cellOf[i]); if !land[c] || !isLandPx[i] { continue }; let k = Int(r.data[i]); if k > 0 && k < K { counts[c * K + k] += w } } }
    for v in 0..<N where land[v] { var bk = 0; var bw: Float = 0; for k in 1..<K where counts[v * K + k] > bw { bw = counts[v * K + k]; bk = k }; out[v] = Double(bk) }
    // a land hex with no land pixels of its own (a rescued island or a lake-filled hex) takes its neighbours' most common value
    for v in 0..<N where land[v] && out[v] == 0 {
      var votes = [Int: Int](); for k in 0..<Int(G.cnt[v]) { let w = Int(G.nb[v * 6 + k]); if out[w] > 0 { votes[Int(out[w]), default: 0] += 1 } }
      if let b = votes.max(by: { $0.value < $1.value }) { out[v] = Double(b.key) }
    }
  case .res:
    var sum = [Double](repeating: 0, count: N), nzW = [Double](repeating: 0, count: N), lw = [Double](repeating: 0, count: N)
    for y in 0..<H { let w = rowW[y]; for x in 0..<W { let i = y * W + x; if !isLandPx[i] { continue }; let c = Int(cellOf[i]); lw[c] += w; let g = r.data[i]; if g > 0 { sum[c] += w * real(g); nzW[c] += w } } }
    for v in 0..<N where land[v] && nzW[v] > 0 { out[v] = (sum[v] / nzW[v]) * min(1, 3 * nzW[v] / max(lw[v], 1e-9)) }
  case .peak, .relief:
    var mx = [Double](repeating: -1e9, count: N), mn = [Double](repeating: 1e9, count: N)
    for y in 0..<H { for x in 0..<W { let i = y * W + x; if !isLandPx[i] { continue }; let c = Int(cellOf[i]); let e = real(r.data[i]); if e > mx[c] { mx[c] = e }; if e < mn[c] { mn[c] = e } } }
    for v in 0..<N where land[v] { if mx[v] > -1e8 { out[v] = { if case .peak = layer.agg { return mx[v] } else { return mx[v] - mn[v] } }() } }
  case .mean:
    var sL = [Double](repeating: 0, count: N), wL = [Double](repeating: 0, count: N), sS = [Double](repeating: 0, count: N), wS = [Double](repeating: 0, count: N)
    for y in 0..<H { let w = rowW[y]; for x in 0..<W { let i = y * W + x; let c = Int(cellOf[i]); let val = real(r.data[i]); if isLandPx[i] { sL[c] += w * val; wL[c] += w } else { sS[c] += w * val; wS[c] += w } } }
    for v in 0..<N {
      if land[v] { out[v] = wL[v] > 0 ? sL[v] / wL[v] : (sL[v] + sS[v]) / max(wL[v] + wS[v], 1e-9) }
      else { out[v] = wS[v] > 0 ? sS[v] / wS[v] : (sL[v] + sS[v]) / max(wL[v] + wS[v], 1e-9) }
    }
  }
  return out
}

var values = [String: [Double]]()
var cache = [String: Raster]()
for layer in LAYERS {
  let r = cache[layer.file] ?? loadGray(file(layer.file))
  if layer.file == "heightmap" { cache[layer.file] = r }
  values[layer.id] = aggregate(layer, r)
  if layer.file != "heightmap" { cache[layer.file] = nil }
  log("layer \(layer.id)")
}
cache = [:]

// lakes and the source's rivers
let rivPx = loadRGBA(file("rivers"))
var lakeW = [Double](repeating: 0, count: N), rivMax = [Double](repeating: 0, count: N)
for y in 0..<H { let w = rowW[y]; for x in 0..<W {
  let i = y * W + x, p = rivPx[i], a = Double(p & 0xFF); if a == 0 { continue }
  let c = Int(cellOf[i]), rr = (p >> 24) & 0xFF, bb = (p >> 8) & 0xFF
  if p == 0x79A1C4FF { lakeW[c] += w } else if rr < 0x40 && bb > 0xC0 { rivMax[c] = max(rivMax[c], a / 255) }
} }
var lake = [Double](repeating: 0, count: N)
for v in 0..<N where land[v] { lake[v] = min(1, lakeW[v] / max(landW[v], 1e-9)) }
values["lake"] = lake
LAYERS.insert(L("lake", "Lake", "Terrain", "rivers", 0, 1, .land, .mean, 8, 0, 1, ""), at: 4)

// rivers on the hexes: drain every land cell to the sea, accumulate runoff, keep the channels the source shows
var down = [Int](repeating: -1, count: N), order = [Int]()
do {
  let elev = values["elev"]!
  var filled = [Double](repeating: 0, count: N), done = [Bool](repeating: false, count: N)
  // binary heap of (elevation, cell)
  var heap = [(Double, Int)]()
  func push(_ e: Double, _ v: Int) { heap.append((e, v)); var i = heap.count - 1; while i > 0 { let p = (i - 1) / 2; if heap[p].0 <= heap[i].0 { break }; heap.swapAt(p, i); i = p } }
  func pop() -> (Double, Int) { let top = heap[0]; let last = heap.removeLast(); if !heap.isEmpty { heap[0] = last; var i = 0; while true { let l = 2 * i + 1, r = l + 1; var m = i; if l < heap.count && heap[l].0 < heap[m].0 { m = l }; if r < heap.count && heap[r].0 < heap[m].0 { m = r }; if m == i { break }; heap.swapAt(i, m); i = m } }; return top }
  for v in 0..<N where !land[v] { var coast = false; for k in 0..<Int(G.cnt[v]) where land[Int(G.nb[v * 6 + k])] { coast = true }; done[v] = true; if coast { push(min(0, elev[v]), v); filled[v] = min(0, elev[v]) } }
  while !heap.isEmpty {
    let (e, v) = pop()
    if land[v] { order.append(v) }
    for k in 0..<Int(G.cnt[v]) { let w = Int(G.nb[v * 6 + k]); if done[w] || !land[w] { continue }; done[w] = true; down[w] = v; filled[w] = max(elev[w], e + 0.01); push(filled[w], w) }
  }
}
var flow = [Double](repeating: 0, count: N)
do {
  let precip = values["precip"]!, arid = values["aridity"]!
  let area = 510_064_472.0 / Double(N)
  for v in landCells { let a = arid[v]; flow[v] = precip[v] * 12 * (a * a / (1 + a * a)) * area / 1e6 }   // km³ a year
  for v in order.reversed() { let d = down[v]; if d >= 0 && land[d] { flow[d] += flow[v] } }
}
// RIVER_STATS=1 prints how many river hexes other thresholds would give, then stops (for tuning).
if ProcessInfo.processInfo.environment["RIVER_STATS"] != nil {
  let sorted = landCells.map { flow[$0] }.sorted()
  for a in [0.25, 0.4, 0.5, 0.6, 0.75] { for pc in [0.0, 0.5, 0.7, 0.8] {
    let fmin = sorted[Int(Double(sorted.count - 1) * pc)]
    var mark = [Bool](repeating: false, count: N)
    for v in landCells where rivMax[v] >= a && flow[v] >= fmin { var c = v; while c >= 0 && land[c] && !mark[c] { mark[c] = true; c = down[c] } }
    print("alpha \(a) flow≥p\(pc): \(mark.filter { $0 }.count)")
  } }
  exit(0)
}
var isRiver = [Bool](repeating: false, count: N)
do {
  let sorted = landCells.map { flow[$0] }.sorted()
  let big = sorted[Int(Double(sorted.count) * 0.985)]   // the largest flows are rivers whatever the source shows
  let minor = sorted[Int(Double(sorted.count - 1) * 0.7)]     // and the source's clearer rivers where enough water gathers
  for v in landCells where (rivMax[v] >= 0.5 && flow[v] >= minor) || flow[v] >= big {
    var c = v; while c >= 0 && land[c] && !isRiver[c] { isRiver[c] = true; c = down[c] }
  }
}
var riverCells = landCells.filter { isRiver[$0] }
let lf = riverCells.map { log10(max(flow[$0], 1e-6)) }, lfMin = lf.min() ?? 0, lfMax = lf.max() ?? 1
log("rivers: \(riverCells.count) river hexes")

// MARK: - encode

func quant(_ layer: Layer, _ x: Double) -> Int {
  if case .cat = layer.agg { return Int(x) }
  let top = Double(layer.top)
  return Int(min(top, max(0, ((x - layer.lo) / (layer.hi - layer.lo) * top).rounded())))
}
var payload = Data()
func putBits(_ flags: [Bool]) { var b = [UInt8](repeating: 0, count: (flags.count + 7) / 8); for (i, f) in flags.enumerated() where f { b[i >> 3] |= 1 << UInt8(i & 7) }; payload.append(contentsOf: b) }
// values delta-coded (wrapping) in domain order; 16-bit values as a high-byte plane then a low-byte plane
func putArray(_ q: [Int], bits: Int) {
  if bits == 8 { var prev = 0; var b = [UInt8](repeating: 0, count: q.count); for (i, x) in q.enumerated() { b[i] = UInt8((x - prev) & 0xFF); prev = x }; payload.append(contentsOf: b) }
  else { var prev = 0; var hi = [UInt8](repeating: 0, count: q.count), lo = hi; for (i, x) in q.enumerated() { let d = (x - prev) & 0xFFFF; hi[i] = UInt8(d >> 8); lo[i] = UInt8(d & 0xFF); prev = x }; payload.append(contentsOf: hi); payload.append(contentsOf: lo) }
}
func putU32(_ xs: [Int]) { var d = Data(count: xs.count * 4); d.withUnsafeMutableBytes { p in let u = p.bindMemory(to: UInt32.self); for (i, x) in xs.enumerated() { u[i] = UInt32(x).littleEndian } }; payload.append(d) }

putBits(land)
putBits(coarseUsed)
var layerMeta = [[String: Any]]()
for layer in LAYERS {
  let vals = values[layer.id]!
  let start = payload.count
  if layer.domain == .land || layer.domain == .both { putArray(landCells.map { quant(layer, vals[$0]) }, bits: layer.bits) }
  if layer.domain == .sea || layer.domain == .both {
    putArray(nearSea.map { quant(layer, vals[$0]) }, bits: layer.bits)
    var sum = [Double](repeating: 0, count: coarseCells.count), n = [Double](repeating: 0, count: coarseCells.count)
    for v in farSea { let r = coarseRank[coarseOf[v]]; sum[r] += vals[v]; n[r] += 1 }
    putArray((0..<coarseCells.count).map { quant(layer, n[$0] > 0 ? sum[$0] / n[$0] : 0) }, bits: layer.bits)
  }
  var m: [String: Any] = ["id": layer.id, "name": layer.name, "group": layer.group, "domain": layer.domain.rawValue, "bits": layer.bits,
                          "lo": layer.lo, "hi": layer.hi, "top": layer.top, "unit": layer.unit, "bytes": payload.count - start]
  if case .cat = layer.agg { m["kind"] = "cat"; m["cats"] = layer.cats } else if case .res = layer.agg { m["kind"] = "res" } else { m["kind"] = "num" }
  layerMeta.append(m)
}
// rivers: cell, downstream cell, size (log of flow, 1–255)
putU32(riverCells)
putU32(riverCells.map { down[$0] })
payload.append(contentsOf: riverCells.map { UInt8(1 + min(254, max(0, Int(((log10(max(flow[$0], 1e-6)) - lfMin) / max(lfMax - lfMin, 1e-9) * 254).rounded())))) })

let compressed = try (payload as NSData).compressed(using: .zlib) as Data   // raw DEFLATE (RFC 1951)
let header: [String: Any] = [
  "format": "klitrpg-world-cells", "version": 1, "source": "World Orogen, seed 69, the moment at 1960 Myr",
  "f": F_FINE, "coarseF": F_COARSE, "nearSea": NEAR_SEA, "cells": N, "landCells": landCells.count, "nearSeaCells": nearSea.count,
  "farSeaCells": farSea.count, "coarseCells": coarseCells.count, "rivers": riverCells.count, "riverFlowLog10": [lfMin, lfMax],
  "payloadBytes": payload.count, "compression": "deflate-raw", "layers": layerMeta,
  "notes": "Payload: land bits (cells), coarse bits (coarse cells), then each layer in order: land cells' values (land, both), near-sea cells' values then coarse cells' values (sea, both); each array delta-coded, 16-bit as high then low byte planes. Then rivers: u32 cells, u32 downstream cells, u8 sizes.",
]
let hdr = try JSONSerialization.data(withJSONObject: header, options: [.sortedKeys])
var out = Data("KLW1".utf8)
var hl = UInt32(hdr.count).littleEndian; out.append(Data(bytes: &hl, count: 4)); out.append(hdr); out.append(compressed)
try out.write(to: URL(fileURLWithPath: outPath))
log("wrote \(outPath): \(out.count) bytes (payload \(payload.count) bytes before compression)")
