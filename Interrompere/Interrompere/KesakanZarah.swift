
import UIKit

// MARK: - Protokol Zarah (Particle Protocol)

protocol ZarahProtokol {
    var saiz: CGSize { get }
    var warna: UIColor { get }
    var kedudukan: CGPoint { get set }
    func hasilkanPandangan() -> UIView
}

// MARK: - Jenis Zarah (Particle Types)

struct ZarahKonfeti: ZarahProtokol {
    let saiz: CGSize
    let warna: UIColor
    var kedudukan: CGPoint
    
    func hasilkanPandangan() -> UIView {
        let pandangan = UIView(frame: CGRect(origin: .zero, size: saiz))
        pandangan.backgroundColor = warna
        pandangan.layer.cornerRadius = min(saiz.width, saiz.height) / 2
        pandangan.center = kedudukan
        return pandangan
    }
}

struct ZarahPercikan: ZarahProtokol {
    let saiz: CGSize
    let warna: UIColor
    var kedudukan: CGPoint
    
    func hasilkanPandangan() -> UIView {
        let pandangan = UIView(frame: CGRect(origin: .zero, size: saiz))
        pandangan.backgroundColor = warna
        pandangan.layer.cornerRadius = min(saiz.width, saiz.height) / 2
        pandangan.center = kedudukan
        return pandangan
    }
}

// MARK: - Konfigurasi Kesan (Effect Configuration)

struct KonfigurasiKesan {
    let bilanganZarah: Int
    let tempohAnimasi: TimeInterval
    let pilihan: PilihanKesan
    
    struct PilihanKesan {
        let julatSudut: ClosedRange<CGFloat>
        let julatJarak: ClosedRange<CGFloat>
        let julatPutaran: ClosedRange<CGFloat>
    }
}

// MARK: - Protokol Penghasil Kesan (Effect Generator Protocol)

protocol PenghasilKesanProtokol {
    func hasilkanKesan(dalam view: UIView, pada lokasi: CGPoint?)
}

// MARK: - Penghasil Konfeti (Confetti Generator)

class PenghasilKonfeti: PenghasilKesanProtokol {
    private let konfigurasi: KonfigurasiKesan
    private let paletWarna: [UIColor]
    
    init(konfigurasi: KonfigurasiKesan? = nil) {
        self.konfigurasi = konfigurasi ?? KonfigurasiKesan(
            bilanganZarah: 50,
            tempohAnimasi: 3.0,
            pilihan: KonfigurasiKesan.PilihanKesan(
                julatSudut: 0...(CGFloat.pi * 2),
                julatJarak: 50...200,
                julatPutaran: 0...(CGFloat.pi * 4)
            )
        )
        
        self.paletWarna = [
            Warna.teksEmas,
            Warna.aksenMerah,
            Warna.aksenHijau,
            Warna.aksenBiru,
            Warna.butangKedua
        ]
    }
    
    func hasilkanKesan(dalam view: UIView, pada lokasi: CGPoint? = nil) {
        let hadRekaBentuk = view.bounds
        
        for _ in 0..<konfigurasi.bilanganZarah {
            let saizZarah = CGSize(width: CGFloat.random(in: 6...10), height: CGFloat.random(in: 6...10))
            let kedudukanX = CGFloat.random(in: 0...hadRekaBentuk.width)
            let kedudukanAwal = CGPoint(x: kedudukanX, y: CGFloat.random(in: -50...0))
            
            let zarah = ZarahKonfeti(
                saiz: saizZarah,
                warna: paletWarna.randomElement() ?? .white,
                kedudukan: kedudukanAwal
            )
            
            animasiZarahJatuh(zarah, dalam: view, hadRekaBentuk: hadRekaBentuk)
        }
    }
    
    private func animasiZarahJatuh(_ zarah: ZarahKonfeti, dalam view: UIView, hadRekaBentuk: CGRect) {
        let pandangan = zarah.hasilkanPandangan()
        view.addSubview(pandangan)
        
        let tempoh = TimeInterval.random(in: 2...4)
        let putaran = CGFloat.random(in: konfigurasi.pilihan.julatPutaran)
        let anjakan = CGFloat.random(in: -100...100)
        
        UIView.animate(
            withDuration: tempoh,
            delay: 0,
            options: .curveEaseIn,
            animations: {
                pandangan.center.y = hadRekaBentuk.height + 50
                pandangan.center.x += anjakan
                pandangan.transform = CGAffineTransform(rotationAngle: putaran)
                pandangan.alpha = 0
            },
            completion: { _ in pandangan.removeFromSuperview() }
        )
    }
}

// MARK: - Penghasil Percikan (Spark Generator)

class PenghasilPercikan: PenghasilKesanProtokol {
    private let konfigurasi: KonfigurasiKesan
    
    init(konfigurasi: KonfigurasiKesan? = nil) {
        self.konfigurasi = konfigurasi ?? KonfigurasiKesan(
            bilanganZarah: 12,
            tempohAnimasi: 0.6,
            pilihan: KonfigurasiKesan.PilihanKesan(
                julatSudut: 0...(CGFloat.pi * 2),
                julatJarak: 40...60,
                julatPutaran: 0...0
            )
        )
    }
    
    func hasilkanKesan(dalam view: UIView, pada lokasi: CGPoint?) {
        guard let pusat = lokasi else { return }
        
        let sudutPerZarah = (CGFloat.pi * 2) / CGFloat(konfigurasi.bilanganZarah)
        
        for i in 0..<konfigurasi.bilanganZarah {
            let saizZarah = CGSize(width: 6, height: 6)
            let zarah = ZarahPercikan(
                saiz: saizZarah,
                warna: Warna.warnaKilau,
                kedudukan: pusat
            )
            
            let sudut = CGFloat(i) * sudutPerZarah
            animasiZarahPercikan(zarah, dalam: view, sudut: sudut, dariPusat: pusat)
        }
    }
    
    private func animasiZarahPercikan(_ zarah: ZarahPercikan, dalam view: UIView, sudut: CGFloat, dariPusat pusat: CGPoint) {
        let pandangan = zarah.hasilkanPandangan()
        view.addSubview(pandangan)
        
        let jarak = CGFloat.random(in: konfigurasi.pilihan.julatJarak)
        let destinasi = CGPoint(
            x: pusat.x + cos(sudut) * jarak,
            y: pusat.y + sin(sudut) * jarak
        )
        
        UIView.animate(
            withDuration: konfigurasi.tempohAnimasi,
            delay: 0,
            options: .curveEaseOut,
            animations: {
                pandangan.center = destinasi
                pandangan.alpha = 0
                pandangan.transform = CGAffineTransform(scaleX: 2, y: 2)
            },
            completion: { _ in pandangan.removeFromSuperview() }
        )
    }
}

// MARK: - Penghasil Kilau (Glow Generator)

class PenghasilKilau {
    func hasilkanKesan(pada view: UIView, tempoh: TimeInterval = 1.0) {
        let lapisan = CALayer()
        lapisan.frame = view.bounds
        lapisan.backgroundColor = Warna.warnaKilau.cgColor
        lapisan.cornerRadius = view.layer.cornerRadius
        lapisan.opacity = 0
        
        view.layer.addSublayer(lapisan)
        
        let animasi = CAKeyframeAnimation(keyPath: "opacity")
        animasi.values = [0, 0.8, 0]
        animasi.keyTimes = [0, 0.5, 1]
        animasi.duration = tempoh
        
        CATransaction.begin()
        CATransaction.setCompletionBlock { lapisan.removeFromSuperlayer() }
        lapisan.add(animasi, forKey: "animasiKilau")
        CATransaction.commit()
    }
}

// MARK: - Kesakan Zarah (Particle Effects - Main Interface)

class KesakanZarah {
    private static let penghasilKonfeti = PenghasilKonfeti()
    private static let penghasilPercikan = PenghasilPercikan()
    private static let penghasilKilau = PenghasilKilau()
    
    static func ciptaKonfeti(dalam view: UIView) {
        penghasilKonfeti.hasilkanKesan(dalam: view, pada: nil)
    }
    
    static func ciptaPercikan(pada point: CGPoint, dalam view: UIView) {
        penghasilPercikan.hasilkanKesan(dalam: view, pada: point)
    }
    
    static func ciptaKilau(pada view: UIView, tempoh: TimeInterval = 1.0) {
        penghasilKilau.hasilkanKesan(pada: view, tempoh: tempoh)
    }
}

