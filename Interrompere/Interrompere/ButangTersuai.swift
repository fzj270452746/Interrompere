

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
                    warna: Warna.aksenMerah,
                    kelegapan: 0.8,
                    jejari: 15,
                    anjakan: CGSize(width: 0, height: 0)
                ),
                padding: UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24),
                diaktifkan: true
            )
        case .kedua:
            return KonfigurasiButang(
                warnaLatar: Warna.butangKedua,
                warnaTeks: Warna.teksUtama,
                fon: Fon.tebal(saiz: 18),
                sudutBulat: 12,
                bayang: KonfigurasiLapisan.KonfigBayang(
                    warna: Warna.aksenBiru,
                    kelegapan: 0.8,
                    jejari: 15,
                    anjakan: CGSize(width: 0, height: 0)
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
        // Enhanced press animation with 3D effect
        UIView.animate(
            withDuration: 0.15,
            delay: 0,
            options: [.allowUserInteraction, .curveEaseOut],
            animations: {
                butang.transform = CGAffineTransform(scaleX: 0.93, y: 0.93)
                    .concatenating(CGAffineTransform(translationX: 0, y: 2))
                butang.alpha = 0.85
                
                // Increase shadow intensity on press
                butang.layer.shadowOpacity = 1.0
                butang.layer.shadowRadius = 18
            }
        )
    }
    
    func sentuhanSelesai(pada butang: UIButton) {
        // Enhanced release animation with spring bounce
        UIView.animate(
            withDuration: 0.3,
            delay: 0,
            usingSpringWithDamping: 0.4,
            initialSpringVelocity: 0.8,
            options: [.allowUserInteraction, .curveEaseOut],
            animations: {
                butang.transform = .identity
                butang.alpha = 1.0
                
                // Restore shadow - keep current shadow settings
                // Shadow will be restored by the button's normal state
            },
            completion: { _ in
                // Add subtle bounce back effect
                UIView.animate(withDuration: 0.15, animations: {
                    butang.transform = CGAffineTransform(scaleX: 1.02, y: 1.02)
                }) { _ in
                    UIView.animate(withDuration: 0.15) {
                        butang.transform = .identity
                    }
                }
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
        
        // Enable text auto-sizing to fit button width
        titleLabel?.adjustsFontSizeToFitWidth = true
        titleLabel?.minimumScaleFactor = 0.7
        titleLabel?.numberOfLines = 1
        titleLabel?.lineBreakMode = .byTruncatingTail
        
        // Apply gradient for main buttons
        if jenisButang == .utama || jenisButang == .kedua {
            aplikasiGradient(konfigurasi: konfigurasi)
        } else {
            backgroundColor = konfigurasi.warnaLatar
        }
        
        layer.cornerRadius = konfigurasi.sudutBulat
        layer.masksToBounds = false
        
        if let bayang = konfigurasi.bayang {
            aplikasiBayang(bayang)
        }
        
        // Add enhanced neon border for main buttons with glow
        if jenisButang == .utama || jenisButang == .kedua {
            layer.borderWidth = 2.5
            let borderColor = jenisButang == .utama ? Warna.butangUtama : Warna.butangKedua
            layer.borderColor = borderColor.withAlphaComponent(0.9).cgColor
            
            // Add outer glow border effect
            let glowLayer = CALayer()
            glowLayer.frame = bounds.insetBy(dx: -3, dy: -3)
            glowLayer.cornerRadius = konfigurasi.sudutBulat + 3
            glowLayer.backgroundColor = UIColor.clear.cgColor
            glowLayer.borderWidth = 1
            glowLayer.borderColor = borderColor.withAlphaComponent(0.4).cgColor
            glowLayer.name = "glowBorderLayer"
            layer.insertSublayer(glowLayer, at: 0)
        }
        
        contentEdgeInsets = konfigurasi.padding
        isEnabled = konfigurasi.diaktifkan
        
        sediakanPenangananSentuhan()
        
        // Add pulsing glow animation
        if jenisButang == .utama || jenisButang == .kedua {
            mulakanAnimasiGlow()
        }
    }
    
    private func aplikasiGradient(konfigurasi: KonfigurasiButang) {
        let gradientLayer = CAGradientLayer()
        gradientLayer.cornerRadius = konfigurasi.sudutBulat
        
        if jenisButang == .utama {
            gradientLayer.colors = [
                Warna.butangUtamaHighlight.cgColor,
                Warna.butangUtama.cgColor,
                Warna.butangUtamaGradient.cgColor
            ]
            gradientLayer.locations = [0, 0.5, 1.0]
        } else if jenisButang == .kedua {
            gradientLayer.colors = [
                Warna.butangKeduaHighlight.cgColor,
                Warna.butangKedua.cgColor,
                Warna.butangKeduaGradient.cgColor
            ]
            gradientLayer.locations = [0, 0.5, 1.0]
        }
        
        // Enhanced diagonal gradient for 3D effect
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.frame = bounds
        gradientLayer.name = "gradientLayer"
        
        // Remove existing gradient if any
        layer.sublayers?.forEach { if $0.name == "gradientLayer" { $0.removeFromSuperlayer() } }
        
        layer.insertSublayer(gradientLayer, at: 0)
        
        // Add inner shadow for depth
        if jenisButang == .utama || jenisButang == .kedua {
            aplikasiBayangDalam(konfigurasi: konfigurasi)
        }
    }
    
    private func aplikasiBayangDalam(konfigurasi: KonfigurasiButang) {
        // Create inner shadow effect using a separate layer
        let innerShadowLayer = CALayer()
        innerShadowLayer.frame = bounds
        innerShadowLayer.cornerRadius = konfigurasi.sudutBulat
        innerShadowLayer.masksToBounds = true
        innerShadowLayer.name = "innerShadowLayer"
        
        let shadowColor = UIColor.black.withAlphaComponent(0.3).cgColor
        innerShadowLayer.shadowColor = shadowColor
        innerShadowLayer.shadowOffset = CGSize(width: 0, height: -2)
        innerShadowLayer.shadowOpacity = 0.5
        innerShadowLayer.shadowRadius = 4
        
        // Remove existing inner shadow if any
        layer.sublayers?.forEach { if $0.name == "innerShadowLayer" { $0.removeFromSuperlayer() } }
        
        if let gradientLayer = layer.sublayers?.first(where: { $0.name == "gradientLayer" }) {
            layer.insertSublayer(innerShadowLayer, above: gradientLayer)
        }
    }
    
    private func mulakanAnimasiGlow() {
        // Enhanced pulsing glow animation
        let animasiOpacity = CABasicAnimation(keyPath: "shadowOpacity")
        animasiOpacity.fromValue = 0.7
        animasiOpacity.toValue = 1.0
        animasiOpacity.duration = 1.2
        animasiOpacity.autoreverses = true
        animasiOpacity.repeatCount = .greatestFiniteMagnitude
        animasiOpacity.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        layer.add(animasiOpacity, forKey: "glowOpacityAnimation")
        
        // Shadow radius animation for breathing effect
        let animasiRadius = CABasicAnimation(keyPath: "shadowRadius")
        animasiRadius.fromValue = 12
        animasiRadius.toValue = 20
        animasiRadius.duration = 1.2
        animasiRadius.autoreverses = true
        animasiRadius.repeatCount = .greatestFiniteMagnitude
        animasiRadius.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        layer.add(animasiRadius, forKey: "glowRadiusAnimation")
        
        // Add subtle scale pulse for extra dynamism
        let animasiSkala = CABasicAnimation(keyPath: "transform.scale")
        animasiSkala.fromValue = 1.0
        animasiSkala.toValue = 1.01
        animasiSkala.duration = 2.0
        animasiSkala.autoreverses = true
        animasiSkala.repeatCount = .greatestFiniteMagnitude
        animasiSkala.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        layer.add(animasiSkala, forKey: "scaleAnimation")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Update gradient frame
        if let gradientLayer = layer.sublayers?.first(where: { $0.name == "gradientLayer" }) as? CAGradientLayer {
            gradientLayer.frame = bounds
            gradientLayer.cornerRadius = layer.cornerRadius
        }
        
        // Update inner shadow frame
        if let innerShadowLayer = layer.sublayers?.first(where: { $0.name == "innerShadowLayer" }) {
            innerShadowLayer.frame = bounds
            innerShadowLayer.cornerRadius = layer.cornerRadius
        }
        
        // Update glow border frame
        if let glowBorderLayer = layer.sublayers?.first(where: { $0.name == "glowBorderLayer" }) {
            glowBorderLayer.frame = bounds.insetBy(dx: -3, dy: -3)
            glowBorderLayer.cornerRadius = layer.cornerRadius + 3
        }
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

