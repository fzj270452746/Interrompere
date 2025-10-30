
import UIKit

// MARK: - Konfigurasi Lapisan (Layer Configuration)

struct KonfigurasiLapisan {
    let bayang: KonfigBayang?
    let sempadan: KonfigSempadan?
    let sudutBulat: CGFloat?
    
    struct KonfigBayang {
        let warna: UIColor
        let kelegapan: Float
        let jejari: CGFloat
        let anjakan: CGSize
    }
    
    struct KonfigSempadan {
        let lebar: CGFloat
        let warna: UIColor
    }
}

extension UIView {
    func aplikasiKonfigurasi(_ konfigurasi: KonfigurasiLapisan) {
        if let bayang = konfigurasi.bayang {
            tambahBayang(warna: bayang.warna, opacity: bayang.kelegapan, radius: bayang.jejari, offset: bayang.anjakan)
        }
        
        if let sempadan = konfigurasi.sempadan {
            tambahSempadan(lebar: sempadan.lebar, warna: sempadan.warna)
        }
        
        if let sudut = konfigurasi.sudutBulat {
            tetapkanSudutBulat(sudut)
        }
    }
}

// MARK: - Protokol Animasi

protocol AnimasiProtokol {
    var tempohAnimasi: TimeInterval { get }
    func laksanakan(pada view: UIView, selesai: (() -> Void)?)
}

// MARK: - Jenis Animasi

enum JenisAnimasi {
    case skala(dari: CGFloat, ke: CGFloat, tempoh: TimeInterval)
    case pudar(jenis: JenisPudar, tempoh: TimeInterval)
    case lantunan(tempoh: TimeInterval)
    case gegaran(intensiti: CGFloat)
    case berputar(sudut: CGFloat, tempoh: TimeInterval)
    
    enum JenisPudar {
        case masuk, keluar
    }
    
    func dapatkanAnimasi() -> AnimasiProtokol {
        switch self {
        case .skala(let dari, let ke, let tempoh):
            return AnimasiSkala(dariSkala: dari, keSkala: ke, tempoh: tempoh)
        case .pudar(let jenis, let tempoh):
            return AnimasiPudar(jenis: jenis, tempoh: tempoh)
        case .lantunan(let tempoh):
            return AnimasiLantun(tempoh: tempoh)
        case .gegaran(let intensiti):
            return AnimasiGegar(intensiti: intensiti)
        case .berputar(let sudut, let tempoh):
            return AnimasiPutar(sudut: sudut, tempoh: tempoh)
        }
    }
}

// MARK: - Implementasi Animasi

struct AnimasiSkala: AnimasiProtokol {
    let dariSkala: CGFloat
    let keSkala: CGFloat
    let tempoh: TimeInterval
    
    var tempohAnimasi: TimeInterval { tempoh }
    
    func laksanakan(pada view: UIView, selesai: (() -> Void)?) {
        view.transform = CGAffineTransform(scaleX: dariSkala, y: dariSkala)
        
        UIView.animate(withDuration: tempoh / 2, animations: {
            view.transform = CGAffineTransform(scaleX: self.keSkala, y: self.keSkala)
        }) { _ in
            UIView.animate(withDuration: self.tempoh / 2, animations: {
                view.transform = CGAffineTransform(scaleX: self.dariSkala, y: self.dariSkala)
            }) { _ in
                selesai?()
            }
        }
    }
}

struct AnimasiPudar: AnimasiProtokol {
    let jenis: JenisAnimasi.JenisPudar
    let tempoh: TimeInterval
    
    var tempohAnimasi: TimeInterval { tempoh }
    
    func laksanakan(pada view: UIView, selesai: (() -> Void)?) {
        let nilaiAwal: CGFloat = jenis == .masuk ? 0 : 1
        let nilaiAkhir: CGFloat = jenis == .masuk ? 1 : 0
        
        view.alpha = nilaiAwal
        UIView.animate(withDuration: tempoh, animations: {
            view.alpha = nilaiAkhir
        }) { _ in
            selesai?()
        }
    }
}

struct AnimasiLantun: AnimasiProtokol {
    let tempoh: TimeInterval
    
    var tempohAnimasi: TimeInterval { tempoh }
    
    func laksanakan(pada view: UIView, selesai: (() -> Void)?) {
        view.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        UIView.animate(
            withDuration: tempoh,
            delay: 0,
            usingSpringWithDamping: 0.5,
            initialSpringVelocity: 0.8,
            options: .curveEaseInOut,
            animations: {
                view.transform = .identity
            },
            completion: { _ in selesai?() }
        )
    }
}

struct AnimasiGegar: AnimasiProtokol {
    let intensiti: CGFloat
    
    var tempohAnimasi: TimeInterval { 0.5 }
    
    func laksanakan(pada view: UIView, selesai: (() -> Void)?) {
        let animasi = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animasi.timingFunction = CAMediaTimingFunction(name: .linear)
        animasi.duration = tempohAnimasi
        animasi.values = [-intensiti, intensiti, -intensiti * 0.8, intensiti * 0.8, -intensiti * 0.5, intensiti * 0.5, 0]
        
        CATransaction.begin()
        CATransaction.setCompletionBlock { selesai?() }
        view.layer.add(animasi, forKey: "gegaran")
        CATransaction.commit()
    }
}

struct AnimasiPutar: AnimasiProtokol {
    let sudut: CGFloat
    let tempoh: TimeInterval
    
    var tempohAnimasi: TimeInterval { tempoh }
    
    func laksanakan(pada view: UIView, selesai: (() -> Void)?) {
        UIView.animate(withDuration: tempoh, animations: {
            view.transform = CGAffineTransform(rotationAngle: self.sudut)
        }) { _ in
            selesai?()
        }
    }
}

// MARK: - Sambutan UIView (UIView Extensions)

extension UIView {
    func tambahBayang(warna: UIColor = .black, opacity: Float = 0.3, radius: CGFloat = 8, offset: CGSize = CGSize(width: 0, height: 4)) {
        layer.shadowColor = warna.cgColor
        layer.shadowOpacity = opacity
        layer.shadowRadius = radius
        layer.shadowOffset = offset
        layer.masksToBounds = false
    }
    
    func tambahSempadan(lebar: CGFloat = 2, warna: UIColor = .white) {
        layer.borderWidth = lebar
        layer.borderColor = warna.cgColor
    }
    
    func tetapkanSudutBulat(_ radius: CGFloat) {
        layer.cornerRadius = radius
        layer.masksToBounds = true
    }
    
    func laksanakanAnimasi(_ jenis: JenisAnimasi, selesai: (() -> Void)? = nil) {
        let animasi = jenis.dapatkanAnimasi()
        animasi.laksanakan(pada: self, selesai: selesai)
    }
    
    // Compatibility methods
    func animasiSkala(dari: CGFloat = 1.0, ke: CGFloat = 1.1, tempoh: TimeInterval = 0.3) {
        laksanakanAnimasi(.skala(dari: dari, ke: ke, tempoh: tempoh))
    }
    
    func animasiPudarMasuk(tempoh: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        laksanakanAnimasi(.pudar(jenis: .masuk, tempoh: tempoh), selesai: completion)
    }
    
    func animasiPudarKeluar(tempoh: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        laksanakanAnimasi(.pudar(jenis: .keluar, tempoh: tempoh), selesai: completion)
    }
    
    func animasiMelantun(completion: (() -> Void)? = nil) {
        laksanakanAnimasi(.lantunan(tempoh: 0.5), selesai: completion)
    }
    
    func animasiGoyang() {
        laksanakanAnimasi(.gegaran(intensiti: 10))
    }
    
    func animasiKelipduduk(ulangan: Int = 3, completion: (() -> Void)? = nil) {
        let konfigAsal = KonfigurasiLapisan(
            bayang: layer.shadowColor.map {
                KonfigurasiLapisan.KonfigBayang(
                    warna: UIColor(cgColor: $0),
                    kelegapan: layer.shadowOpacity,
                    jejari: layer.shadowRadius,
                    anjakan: layer.shadowOffset
                )
            },
            sempadan: nil,
            sudutBulat: nil
        )
        
        var kiraan = 0
        let pemasa = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            
            kiraan += 1
            
            if kiraan % 2 == 1 {
                self.layer.shadowColor = Warna.warnaKilau.cgColor
                self.layer.shadowOpacity = 1.0
                self.layer.shadowRadius = 15
                self.alpha = 0.7
            } else {
                if let bayang = konfigAsal.bayang {
                    self.layer.shadowColor = bayang.warna.cgColor
                    self.layer.shadowOpacity = bayang.kelegapan
                    self.layer.shadowRadius = bayang.jejari
                }
                self.alpha = 1.0
            }
            
            if kiraan >= ulangan * 2 {
                timer.invalidate()
            completion?()
            }
        }
        pemasa.fire()
    }
}

