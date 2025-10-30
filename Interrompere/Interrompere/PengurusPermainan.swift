

import Foundation

// MARK: - Kedudukan Grid (Grid Position)

struct KedudukanGrid: Hashable {
    let indeksBaris: Int
    let indeksLajur: Int
    
    var baris: Int { indeksBaris }
    var lajur: Int { indeksLajur }
    
    func ke(arah: ArahPapan, langkah: Int = 1) -> KedudukanGrid {
        switch arah {
        case .mendatar: return KedudukanGrid(indeksBaris: indeksBaris, indeksLajur: indeksLajur + langkah)
        case .menegak: return KedudukanGrid(indeksBaris: indeksBaris + langkah, indeksLajur: indeksLajur)
        }
    }
}

enum ArahPapan {
    case mendatar
    case menegak
}

// MARK: - Jenis Padanan (Match Type)

enum JenisPadanan {
    case pasangan, shunzi, kekezi, gangzi
    
    var nilaiSkor: Int {
        switch self {
        case .pasangan: return 5
        case .shunzi, .kekezi: return 10
        case .gangzi: return 30
        }
    }
    
    var panjangPadanan: Int {
        switch self {
        case .pasangan: return 2
        case .shunzi, .kekezi: return 3
        case .gangzi: return 4
        }
    }
}

// MARK: - Hasil Padanan (Match Result)

struct HasilPadanan {
    let kategoriPadanan: JenisPadanan
    let lokasiKeriping: Set<KedudukanGrid>
    
    var jenis: JenisPadanan { kategoriPadanan }
    var kedudukan: [KedudukanGrid] { Array(lokasiKeriping) }
    var skor: Int { kategoriPadanan.nilaiSkor }
}

// MARK: - Protokol Papan Permainan

protocol PapanPermainanProtokol {
    var dimensiPapan: Int { get }
    func ambilKeriping(pada kedudukan: KedudukanGrid) -> KeripingMahjong?
    func ambilSemuaKeriping() -> [[KeripingMahjong]]
    mutating func tetapkanKeriping(_ keriping: KeripingMahjong, pada kedudukan: KedudukanGrid)
    mutating func kemaskiniPapan(dengan keriping: [[KeripingMahjong]])
}

// MARK: - Papan Permainan

struct PapanPermainan: PapanPermainanProtokol {
    private var strukturGrid: [[KeripingMahjong]]
    let dimensiPapan: Int
    
    init(saiz: Int, penjana: PenjanaKeripingProtokol) {
        self.dimensiPapan = saiz
        self.strukturGrid = (0..<saiz).map { _ in penjana.hasilkanKoleksi(bilangan: saiz) }
    }
    
    func ambilKeriping(pada kedudukan: KedudukanGrid) -> KeripingMahjong? {
        guard kedudukanSah(kedudukan) else { return nil }
        return strukturGrid[kedudukan.baris][kedudukan.lajur]
    }
    
    func ambilSemuaKeriping() -> [[KeripingMahjong]] {
        return strukturGrid
    }
    
    mutating func tetapkanKeriping(_ keriping: KeripingMahjong, pada kedudukan: KedudukanGrid) {
        guard kedudukanSah(kedudukan) else { return }
        strukturGrid[kedudukan.baris][kedudukan.lajur] = keriping
    }
    
    mutating func kemaskiniPapan(dengan keriping: [[KeripingMahjong]]) {
        self.strukturGrid = keriping
    }
    
    private func kedudukanSah(_ kedudukan: KedudukanGrid) -> Bool {
        return (0..<dimensiPapan).contains(kedudukan.baris) && 
               (0..<dimensiPapan).contains(kedudukan.lajur)
    }
}

// MARK: - Pencari Padanan (Match Finder)

protocol PencariPadananProtokol {
    func cariPadanan(dalam papan: PapanPermainanProtokol) -> [HasilPadanan]
}

class PencariPadananBerantai: PencariPadananProtokol {
    private let pengesah: PengesahPadananProtokol
    private let strategiUrutan: [JenisPadanan] = [.gangzi, .kekezi, .shunzi, .pasangan]
    
    init(pengesah: PengesahPadananProtokol = PengesahPadanan()) {
        self.pengesah = pengesah
    }
    
    func cariPadanan(dalam papan: PapanPermainanProtokol) -> [HasilPadanan] {
        var semuaPadanan: [HasilPadanan] = []
        var kedudukanTerpakai = Set<KedudukanGrid>()
        
        for jenisPadanan in strategiUrutan {
            let padananBaru = cariPadananJenis(
                jenisPadanan, 
                dalam: papan, 
                kecuali: kedudukanTerpakai
            )
            
            for padanan in padananBaru {
                kedudukanTerpakai.formUnion(padanan.lokasiKeriping)
                semuaPadanan.append(padanan)
            }
        }
        
        return semuaPadanan
    }
    
    private func cariPadananJenis(
        _ jenis: JenisPadanan,
        dalam papan: PapanPermainanProtokol,
        kecuali digunakan: Set<KedudukanGrid>
    ) -> [HasilPadanan] {
        var padanan: [HasilPadanan] = []
        let panjang = jenis.panjangPadanan
        
        padanan += cariDalam(arah: .mendatar, panjang: panjang, jenis: jenis, papan: papan, digunakan: digunakan)
        padanan += cariDalam(arah: .menegak, panjang: panjang, jenis: jenis, papan: papan, digunakan: digunakan)
        
        return padanan
    }
    
    private func cariDalam(
        arah: ArahPapan,
        panjang: Int,
        jenis: JenisPadanan,
        papan: PapanPermainanProtokol,
        digunakan: Set<KedudukanGrid>
    ) -> [HasilPadanan] {
        var hasil: [HasilPadanan] = []
        let dimensi = papan.dimensiPapan
        
        let julatBaris: any Collection<Int>
        let julatLajur: any Collection<Int>
        
        if arah == .mendatar {
            julatBaris = 0..<dimensi
            julatLajur = 0...(dimensi - panjang)
        } else {
            julatBaris = 0...(dimensi - panjang)
            julatLajur = 0..<dimensi
        }
        
        for baris in julatBaris {
            for lajur in julatLajur {
                let kedudukanAwal = KedudukanGrid(indeksBaris: baris, indeksLajur: lajur)
                let kedudukanSet = Set((0..<panjang).map { kedudukanAwal.ke(arah: arah, langkah: $0) })
                
                guard kedudukanSet.isDisjoint(with: digunakan) else { continue }
                
                let keripingSet = kedudukanSet.compactMap { papan.ambilKeriping(pada: $0) }
                guard keripingSet.count == panjang else { continue }
                
                if sahkanPadanan(jenis: jenis, keriping: keripingSet) {
                    hasil.append(HasilPadanan(kategoriPadanan: jenis, lokasiKeriping: kedudukanSet))
                }
            }
        }
        
        return hasil
    }
    
    private func sahkanPadanan(jenis: JenisPadanan, keriping: [KeripingMahjong]) -> Bool {
        switch jenis {
        case .pasangan: return pengesah.sahkanPasangan(keriping)
        case .kekezi: return pengesah.sahkanKekezi(keriping)
        case .shunzi: return pengesah.sahkanShunzi(keriping)
        case .gangzi: return pengesah.sahkanGangzi(keriping)
        }
    }
}

// MARK: - Status Permainan (Game State)

enum StatusPermainan {
    case belumMula
    case sedangBerjalan
    case menungguInput
    case memproses
    case selesai
}

// MARK: - Pengurus Permainan (Game Manager)

class PengurusPermainan {
    private var papanPermainan: PapanPermainan
    private let penjanaKeriping: PenjanaKeripingProtokol
    private let pencariPadanan: PencariPadananProtokol
    
    private(set) var skorSemasa: Int = 0
    private(set) var statusSemasa: StatusPermainan = .belumMula
    
    init(saizGrid: Int = 5, 
         penjana: PenjanaKeripingProtokol? = nil,
         pencari: PencariPadananProtokol? = nil) {
        self.penjanaKeriping = penjana ?? PenjanaKeripingRawak()
        self.pencariPadanan = pencari ?? PencariPadananBerantai()
        self.papanPermainan = PapanPermainan(saiz: saizGrid, penjana: self.penjanaKeriping)
        self.statusSemasa = .menungguInput
    }
    
    func mulakanPapanBaru() {
        papanPermainan = PapanPermainan(saiz: papanPermainan.dimensiPapan, penjana: penjanaKeriping)
        skorSemasa = 0
        statusSemasa = .menungguInput
    }
    
    func dapatkanKeriping(baris: Int, lajur: Int) -> KeripingMahjong? {
        let kedudukan = KedudukanGrid(indeksBaris: baris, indeksLajur: lajur)
        return papanPermainan.ambilKeriping(pada: kedudukan)
    }
    
    func dapatkanSemuaKeriping() -> [[KeripingMahjong]] {
        return papanPermainan.ambilSemuaKeriping()
    }
    
    func putarKeriping() -> [[KeripingMahjong]] {
        statusSemasa = .memproses
        let keripingBaru = penjanaKeriping.hasilkanKoleksi(bilangan: papanPermainan.dimensiPapan * papanPermainan.dimensiPapan)
        
        var grid: [[KeripingMahjong]] = []
        for i in stride(from: 0, to: keripingBaru.count, by: papanPermainan.dimensiPapan) {
            let baris = Array(keripingBaru[i..<min(i + papanPermainan.dimensiPapan, keripingBaru.count)])
            grid.append(baris)
        }
        
        papanPermainan.kemaskiniPapan(dengan: grid)
        statusSemasa = .menungguInput
        return grid
    }
    
    func periksaSemuaPadanan() -> [HasilPadanan] {
        return pencariPadanan.cariPadanan(dalam: papanPermainan)
    }
    
    func tambahSkor(_ tambahan: Int) {
        skorSemasa += tambahan
    }
    
    func resetSkor() {
        skorSemasa = 0
    }
}

