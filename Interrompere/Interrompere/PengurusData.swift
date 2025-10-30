

import Foundation

// MARK: - Protokol Simpanan (Storage Protocol)

protocol SimpananProtokol {
    func simpan<T: Encodable>(_ objek: T, untukKunci kunci: String) -> Bool
    func muat<T: Decodable>(kunci: String, jenis: T.Type) -> T?
    func hapus(kunci: String)
    func hapusSemua()
}

// MARK: - Simpanan UserDefaults

class SimpananUserDefaults: SimpananProtokol {
    private let penyimpan = UserDefaults.standard
    private let pengkod = JSONEncoder()
    private let penyahkod = JSONDecoder()
    
    func simpan<T: Encodable>(_ objek: T, untukKunci kunci: String) -> Bool {
        guard let data = try? pengkod.encode(objek) else { return false }
        penyimpan.set(data, forKey: kunci)
        return true
    }
    
    func muat<T: Decodable>(kunci: String, jenis: T.Type) -> T? {
        guard let data = penyimpan.data(forKey: kunci),
              let objek = try? penyahkod.decode(jenis, from: data) else {
            return nil
        }
        return objek
    }
    
    func hapus(kunci: String) {
        penyimpan.removeObject(forKey: kunci)
    }
    
    func hapusSemua() {
        if let identifikasi = Bundle.main.bundleIdentifier {
            penyimpan.removePersistentDomain(forName: identifikasi)
        }
    }
}

// MARK: - Protokol Repositori

protocol RepositoriProtokol {
    associatedtype TipData
    func ambilSemua() -> [TipData]
    func simpanSemua(_ data: [TipData])
    func kemaKini(_ data: TipData, di indeks: Int)
}

// MARK: - Repositori Aras (Level Repository)

class RepositoriAras: RepositoriProtokol {
    typealias TipData = Aras
    
    private let simpanan: SimpananProtokol
    private let kunciPenyimpanan = "repo_aras_v2"
    
    init(simpanan: SimpananProtokol = SimpananUserDefaults()) {
        self.simpanan = simpanan
    }
    
    func ambilSemua() -> [Aras] {
        if let data = simpanan.muat(kunci: kunciPenyimpanan, jenis: [Aras].self) {
            return data
        }
        
        let dataAwal = PenjanaAras.hasilkanKoleksiAras(jumlah: 40)
        let _ = simpanan.simpan(dataAwal, untukKunci: kunciPenyimpanan)
        return dataAwal
    }
    
    func simpanSemua(_ data: [Aras]) {
        let _ = simpanan.simpan(data, untukKunci: kunciPenyimpanan)
    }
    
    func kemaKini(_ data: Aras, di indeks: Int) {
        var semuaData = ambilSemua()
        guard indeks >= 0 && indeks < semuaData.count else { return }
        semuaData[indeks] = data
        simpanSemua(semuaData)
    }
    
    func kemaKiniMengikutNombor(_ nomborAras: Int, skorBaru: Int) {
        var semuaAras = ambilSemua()
        
        guard let indeks = semuaAras.firstIndex(where: { $0.nomborAras == nomborAras }) else { return }
        
        if skorBaru > semuaAras[indeks].skorTertinggi {
            semuaAras[indeks].skorTertinggi = skorBaru
        }
        
        let indeksBerikut = indeks + 1
        if indeksBerikut < semuaAras.count {
            semuaAras[indeksBerikut].dikunciTerbuka = true
        }
        
        simpanSemua(semuaAras)
    }
}

// MARK: - Repositori Skor (Score Repository)

class RepositoriSkor: RepositoriProtokol {
    typealias TipData = RekodSkor
    
    private let simpanan: SimpananProtokol
    private let kunciPenyimpanan = "repo_skor_v2"
    private let hadMaksimum = 100
    
    init(simpanan: SimpananProtokol = SimpananUserDefaults()) {
        self.simpanan = simpanan
    }
    
    func ambilSemua() -> [RekodSkor] {
        return simpanan.muat(kunci: kunciPenyimpanan, jenis: [RekodSkor].self) ?? []
    }
    
    func simpanSemua(_ data: [RekodSkor]) {
        let dataDisusun = data.sorted { $0.skor > $1.skor }
        let dataTermampat = Array(dataDisusun.prefix(hadMaksimum))
        let _ = simpanan.simpan(dataTermampat, untukKunci: kunciPenyimpanan)
    }
    
    func kemaKini(_ data: RekodSkor, di indeks: Int) {
        var semuaData = ambilSemua()
        guard indeks >= 0 && indeks < semuaData.count else { return }
        semuaData[indeks] = data
        simpanSemua(semuaData)
    }
    
    func tambahRekodBaru(_ skor: Int) {
        guard skor > 0 else { return }
        
        var semuaRekod = ambilSemua()
        let rekodBaru = RekodSkor(skor: skor)
        semuaRekod.append(rekodBaru)
        simpanSemua(semuaRekod)
    }
}

// MARK: - Pengurus Data (Data Manager)

class PengurusData {
    static let dikongsi = PengurusData()
    
    private let repositoriAras: RepositoriAras
    private let repositoriSkor: RepositoriSkor
    
    init(repositoriAras: RepositoriAras? = nil, repositoriSkor: RepositoriSkor? = nil) {
        self.repositoriAras = repositoriAras ?? RepositoriAras()
        self.repositoriSkor = repositoriSkor ?? RepositoriSkor()
    }
    
    func simpanAras(_ aras: [Aras]) {
        repositoriAras.simpanSemua(aras)
    }
    
    func muatAras() -> [Aras] {
        return repositoriAras.ambilSemua()
    }
    
    func kemaKiniAras(nomborAras: Int, skorBaru: Int) {
        repositoriAras.kemaKiniMengikutNombor(nomborAras, skorBaru: skorBaru)
    }
    
    func simpanSkorMasa(_ skor: Int) {
        repositoriSkor.tambahRekodBaru(skor)
    }
    
    func muatSemuaSkorMasa() -> [RekodSkor] {
        return repositoriSkor.ambilSemua()
    }
    
    func resetSemuaData() {
        let dataArasBaru = PenjanaAras.hasilkanKoleksiAras(jumlah: 40)
        repositoriAras.simpanSemua(dataArasBaru)
        repositoriSkor.simpanSemua([])
    }
}

// MARK: - Penjana Aras (Level Generator)

struct PenjanaAras {
    static func hasilkanKoleksiAras(jumlah: Int) -> [Aras] {
        return (1...jumlah).map { nombor in
            let formula = KonfigurasiAras.formulaSasaran
            let sasaran = formula.asas + (nombor - 1) * formula.pertambahan
            let terbuka = (nombor == 1)
            return Aras(nomborAras: nombor, sasaranSkor: sasaran, dikunciTerbuka: terbuka)
        }
    }
}

// MARK: - Konfigurasi Aras

struct KonfigurasiAras {
    struct Formula {
        let asas: Int
        let pertambahan: Int
    }
    
    static let formulaSasaran = Formula(asas: 50, pertambahan: 20)
}

