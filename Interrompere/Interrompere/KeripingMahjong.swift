

import Foundation

// MARK: - Protokol Keriping (Tile Protocol)

protocol KeripingProtokol {
    var ciriKhas: CiriKeripingKhas { get }
    var identiti: UUID { get }
    func samaDengan(_ keripingLain: KeripingProtokol) -> Bool
    func bolehBentukJujukan() -> Bool
}

// MARK: - Jenis Keriping (Tile Type)

enum JenisKeriping: String, CaseIterable, Codable {
    case haorim = "Haorim"
    case fqoaki = "Fqoaki"
    case weirz = "Weirz"
    case zoirx = "Zoirx"
    
    var hadNilai: ClosedRange<Int> {
        return self == .zoirx ? 1...7 : 1...9
    }
    
    var kebarangkalian: Double {
        return self == .zoirx ? 0.10 : 0.30
    }
}

// MARK: - Ciri Khas Keriping (Tile Characteristics)

struct CiriKeripingKhas: Hashable {
    let kategori: JenisKeriping
    let indeksNilai: Int
    
    var perwakilan: String {
        return "\(kategori.rawValue)_\(indeksNilai)"
    }
}

// MARK: - Model Keriping Mahjong

struct KeripingMahjong: KeripingProtokol, Hashable {
    let ciriKhas: CiriKeripingKhas
    let identiti: UUID
    
    var jenis: JenisKeriping { ciriKhas.kategori }
    var nilai: Int { ciriKhas.indeksNilai }
    var namaImej: String { ciriKhas.perwakilan }
    
    init(kategori: JenisKeriping, indeks: Int) {
        self.ciriKhas = CiriKeripingKhas(kategori: kategori, indeksNilai: indeks)
        self.identiti = UUID()
    }
    
    init(jenis: JenisKeriping, nilai: Int) {
        self.init(kategori: jenis, indeks: nilai)
    }
    
    func samaDengan(_ keripingLain: KeripingProtokol) -> Bool {
        guard let lain = keripingLain as? KeripingMahjong else { return false }
        return self.ciriKhas == lain.ciriKhas
    }
    
    func bolehBentukJujukan() -> Bool {
        return ciriKhas.kategori != .zoirx
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(ciriKhas)
    }
    
    static func == (lhs: KeripingMahjong, rhs: KeripingMahjong) -> Bool {
        return lhs.ciriKhas == rhs.ciriKhas
    }
}

// MARK: - Penjana Keriping (Tile Generator)

protocol PenjanaKeripingProtokol {
    func hasilkanKeriping() -> KeripingMahjong
    func hasilkanKoleksi(bilangan: Int) -> [KeripingMahjong]
}

class PenjanaKeripingRawak: PenjanaKeripingProtokol {
    private let jenisKeriping: [JenisKeriping]
    private let kebarangkalianKumulatif: [Double]
    
    init(jenisDisertakan: [JenisKeriping] = JenisKeriping.allCases) {
        self.jenisKeriping = jenisDisertakan
        
        var kumulatif: [Double] = []
        var jumlah = 0.0
        for jenis in jenisDisertakan {
            jumlah += jenis.kebarangkalian
            kumulatif.append(jumlah)
        }
        self.kebarangkalianKumulatif = kumulatif.map { $0 / jumlah }
    }
    
    func hasilkanKeriping() -> KeripingMahjong {
        let nilaiRawak = Double.random(in: 0...1)
        
        for (indeks, ambang) in kebarangkalianKumulatif.enumerated() {
            if nilaiRawak <= ambang {
                let jenisTerpilih = jenisKeriping[indeks]
                let nilaiTerpilih = Int.random(in: jenisTerpilih.hadNilai)
                return KeripingMahjong(kategori: jenisTerpilih, indeks: nilaiTerpilih)
            }
        }
        
        let jenisLalai = jenisKeriping.first ?? .haorim
        return KeripingMahjong(kategori: jenisLalai, indeks: Int.random(in: jenisLalai.hadNilai))
    }
    
    func hasilkanKoleksi(bilangan: Int) -> [KeripingMahjong] {
        return (0..<bilangan).map { _ in hasilkanKeriping() }
    }
}

// MARK: - Pengesah Padanan (Match Validator)

protocol PengesahPadananProtokol {
    func sahkanPasangan(_ keriping: [KeripingMahjong]) -> Bool
    func sahkanKekezi(_ keriping: [KeripingMahjong]) -> Bool
    func sahkanShunzi(_ keriping: [KeripingMahjong]) -> Bool
    func sahkanGangzi(_ keriping: [KeripingMahjong]) -> Bool
}

class PengesahPadanan: PengesahPadananProtokol {
    
    func sahkanPasangan(_ keriping: [KeripingMahjong]) -> Bool {
        guard keriping.count == 2 else { return false }
        return keriping.allSatisfy { $0.samaDengan(keriping[0]) }
    }
    
    func sahkanKekezi(_ keriping: [KeripingMahjong]) -> Bool {
        guard keriping.count == 3 else { return false }
        return keriping.dropFirst().allSatisfy { $0.samaDengan(keriping[0]) }
    }
    
    func sahkanShunzi(_ keriping: [KeripingMahjong]) -> Bool {
        guard keriping.count == 3 else { return false }
        guard keriping[0].bolehBentukJujukan() else { return false }
        
        let jenisUnik = Set(keriping.map { $0.jenis })
        guard jenisUnik.count == 1 else { return false }
        
        let nilaiTersusun = keriping.map { $0.nilai }.sorted()
        return nilaiTersusun.indices.dropFirst().allSatisfy { 
            nilaiTersusun[$0] == nilaiTersusun[$0 - 1] + 1 
        }
    }
    
    func sahkanGangzi(_ keriping: [KeripingMahjong]) -> Bool {
        guard keriping.count == 4 else { return false }
        return keriping.dropFirst().allSatisfy { $0.samaDengan(keriping[0]) }
    }
}

