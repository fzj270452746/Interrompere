

import UIKit

// MARK: - Jenis Butang (Button Type)
    
    enum JenisButang {
    case utama, kedua, kecil, dikunci
    
    var konfigurasi: KonfigurasiButang {
        switch self {
        case .utama:
            return KonfigurasiButang(
                warnaLatar: Warna.butangUtama,
                warnaTeks: Warna.teksUtama,
                fon: Fon.tebal(saiz: 20),
                sudutBulat: 15,
                bayang: KonfigurasiLapisan.KonfigBayang(
                    warna: .black,
                    kelegapan: 0.4,
                    jejari: 10,
                    anjakan: CGSize(width: 0, height: 4)
                ),
                padding: UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24),
                diaktifkan: true
            )
        case .kedua:
            return KonfigurasiButang(
                warnaLatar: Warna.butangKedua,
                warnaTeks: Warna.teksKedua,
                fon: Fon.tebal(saiz: 18),
                sudutBulat: 12,
                bayang: KonfigurasiLapisan.KonfigBayang(
                    warna: .black,
                    kelegapan: 0.3,
                    jejari: 8,
                    anjakan: CGSize(width: 0, height: 3)
                ),
                padding: UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24),
                diaktifkan: true
            )
        case .kecil:
            return KonfigurasiButang(
                warnaLatar: Warna.butangUtama,
                warnaTeks: Warna.teksUtama,
                fon: Fon.sederhana(saiz: 16),
                sudutBulat: 10,
                bayang: KonfigurasiLapisan.KonfigBayang(
                    warna: .black,
                    kelegapan: 0.3,
                    jejari: 6,
                    anjakan: CGSize(width: 0, height: 2)
                ),
                padding: UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24),
                diaktifkan: true
            )
        case .dikunci:
            return KonfigurasiButang(
                warnaLatar: Warna.butangDikunci,
                warnaTeks: Warna.teksUtama.withAlphaComponent(0.6),
                fon: Fon.sederhana(saiz: 16),
                sudutBulat: 10,
                bayang: nil,
                padding: UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24),
                diaktifkan: false
            )
        }
    }
}

// MARK: - Konfigurasi Butang

struct KonfigurasiButang {
    let warnaLatar: UIColor
    let warnaTeks: UIColor
    let fon: UIFont
    let sudutBulat: CGFloat
    let bayang: KonfigurasiLapisan.KonfigBayang?
    let padding: UIEdgeInsets
    let diaktifkan: Bool
}

// MARK: - Protokol Pengurus Sentuhan

protocol PengurusSentuhanButangProtokol {
    func sentuhanDimulakan(pada butang: UIButton)
    func sentuhanSelesai(pada butang: UIButton)
}

// MARK: - Pengurus Sentuhan Butang

class PengurusSentuhanButang: PengurusSentuhanButangProtokol {
    func sentuhanDimulakan(pada butang: UIButton) {
        UIView.animate(
            withDuration: 0.1,
            delay: 0,
            options: [.allowUserInteraction, .curveEaseOut],
            animations: {
                butang.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
                butang.alpha = 0.8
            }
        )
    }
    
    func sentuhanSelesai(pada butang: UIButton) {
        UIView.animate(
            withDuration: 0.1,
            delay: 0,
            usingSpringWithDamping: 0.5,
            initialSpringVelocity: 0.5,
            options: [.allowUserInteraction],
            animations: {
                butang.transform = .identity
                butang.alpha = 1.0
            }
        )
    }
}

// MARK: - Butang Tersuai (Custom Button)

class ButangTersuai: UIButton {
    private let jenisButang: JenisButang
    private let pengurusSentuhan = PengurusSentuhanButang()
    
    init(tajuk: String, jenis: JenisButang = .utama) {
        self.jenisButang = jenis
        super.init(frame: .zero)
        konfigurasiButang(tajuk: tajuk)
    }
    
    required init?(coder: NSCoder) {
        self.jenisButang = .utama
        super.init(coder: coder)
        konfigurasiButang(tajuk: "Button")
    }
    
    private func konfigurasiButang(tajuk: String) {
        let konfigurasi = jenisButang.konfigurasi
        
        setTitle(tajuk, for: .normal)
        setTitleColor(konfigurasi.warnaTeks, for: .normal)
        titleLabel?.font = konfigurasi.fon
        
        backgroundColor = konfigurasi.warnaLatar
        layer.cornerRadius = konfigurasi.sudutBulat
        layer.masksToBounds = false
        
        if let bayang = konfigurasi.bayang {
            aplikasiBayang(bayang)
        }
        
        contentEdgeInsets = konfigurasi.padding
        isEnabled = konfigurasi.diaktifkan
        
        sediakanPenangananSentuhan()
    }
    
    private func aplikasiBayang(_ bayang: KonfigurasiLapisan.KonfigBayang) {
        layer.shadowColor = bayang.warna.cgColor
        layer.shadowOpacity = bayang.kelegapan
        layer.shadowRadius = bayang.jejari
        layer.shadowOffset = bayang.anjakan
    }
    
    private func sediakanPenangananSentuhan() {
        addTarget(self, action: #selector(sentuhanDimulakan), for: .touchDown)
        addTarget(self, action: #selector(sentuhanSelesai), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    @objc private func sentuhanDimulakan() {
        pengurusSentuhan.sentuhanDimulakan(pada: self)
    }
    
    @objc private func sentuhanSelesai() {
        pengurusSentuhan.sentuhanSelesai(pada: self)
    }
    
    func kemaKiniTajuk(_ tajukBaru: String) {
        setTitle(tajukBaru, for: .normal)
    }
    
    func tetapkanDikunci(_ dikunci: Bool) {
        isEnabled = !dikunci
        let konfigurasi = dikunci ? JenisButang.dikunci.konfigurasi : jenisButang.konfigurasi
        backgroundColor = konfigurasi.warnaLatar
        setTitleColor(konfigurasi.warnaTeks, for: .normal)
    }
    
    func ubahGaya(ke jenisBaru: JenisButang) {
        let konfigurasi = jenisBaru.konfigurasi
        
        UIView.animate(withDuration: 0.3) {
            self.backgroundColor = konfigurasi.warnaLatar
            self.setTitleColor(konfigurasi.warnaTeks, for: .normal)
            self.titleLabel?.font = konfigurasi.fon
            self.layer.cornerRadius = konfigurasi.sudutBulat
        }
        
        if let bayang = konfigurasi.bayang {
            aplikasiBayang(bayang)
        }
        
        isEnabled = konfigurasi.diaktifkan
    }
}

