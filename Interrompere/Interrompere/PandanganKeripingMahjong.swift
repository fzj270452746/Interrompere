
import UIKit

// MARK: - Protokol Delegat Keriping

protocol KeripingDelegat: AnyObject {
    func keripingDidakTap(_ pandangan: PandanganKeripingMahjong)
    func keripingSelesaiAnimasi(_ pandangan: PandanganKeripingMahjong)
}

// MARK: - Status Pandangan Keriping

enum StatusPandanganKeriping {
    case biasa
    case disorot
    case animasi
    case nyahaktif
}

// MARK: - Konfigurasi Pandangan Keriping

struct KonfigurasiPandanganKeriping {
    let warnaLatar: UIColor
    let sudutBulat: CGFloat
    let bayang: KonfigurasiLapisan.KonfigBayang
    let sempadan: KonfigurasiLapisan.KonfigSempadan
    let padding: UIEdgeInsets
    
    static let lalai = KonfigurasiPandanganKeriping(
        warnaLatar: Warna.latarKeriping,
        sudutBulat: 12,
        bayang: KonfigurasiLapisan.KonfigBayang(
            warna: UIColor(red: 0.1, green: 0.1, blue: 0.3, alpha: 1.0),
            kelegapan: 0.4,
            jejari: 8,
            anjakan: CGSize(width: 0, height: 4)
        ),
        sempadan: KonfigurasiLapisan.KonfigSempadan(
            lebar: 2,
            warna: UIColor(white: 0.9, alpha: 0.6)
        ),
        padding: UIEdgeInsets(top: 6, left: 6, bottom: 6, right: 6)
    )
    
    static let disorot = KonfigurasiPandanganKeriping(
        warnaLatar: Warna.warnaPadanan,
        sudutBulat: 12,
        bayang: KonfigurasiLapisan.KonfigBayang(
            warna: Warna.neonEmasGlow,
            kelegapan: 1.0,
            jejari: 20,
            anjakan: CGSize(width: 0, height: 0)
        ),
        sempadan: KonfigurasiLapisan.KonfigSempadan(
            lebar: 3,
            warna: Warna.teksEmas
        ),
        padding: UIEdgeInsets(top: 6, left: 6, bottom: 6, right: 6)
    )
}

// MARK: - Pengurus Animasi Keriping

class PengurusAnimasiKeriping {
    func putarPandangan(_ view: UIView, selesai: @escaping () -> Void) {
        // Enhanced 3D flip animation with perspective
        var transform = CATransform3DIdentity
        transform.m34 = -1.0 / 1000.0
        
        let animasi = CABasicAnimation(keyPath: "transform.rotation.y")
        animasi.fromValue = 0
        animasi.toValue = Double.pi * 2
        animasi.duration = 0.6
        animasi.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        
        // Add scale animation for more dramatic effect
        let animasiSkala = CABasicAnimation(keyPath: "transform.scale")
        animasiSkala.fromValue = 1.0
        animasiSkala.toValue = 0.9
        animasiSkala.duration = 0.3
        animasiSkala.autoreverses = true
        animasiSkala.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        
        // Add glow pulse during rotation
        let animasiGlow = CABasicAnimation(keyPath: "shadowRadius")
        animasiGlow.fromValue = 8
        animasiGlow.toValue = 15
        animasiGlow.duration = 0.6
        animasiGlow.autoreverses = true
        animasiGlow.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        
        view.layer.transform = transform
        
        CATransaction.begin()
        CATransaction.setCompletionBlock(selesai)
        view.layer.add(animasi, forKey: "animasiPutaran")
        view.layer.add(animasiSkala, forKey: "animasiSkala")
        view.layer.add(animasiGlow, forKey: "animasiGlow")
        CATransaction.commit()
    }
    
    func ubahStatus(_ view: UIView, konfigurasi: KonfigurasiPandanganKeriping, skala: CGFloat = 1.0, selesai: (() -> Void)? = nil) {
        UIView.animate(
            withDuration: 0.4,
            delay: 0,
            usingSpringWithDamping: 0.6,
            initialSpringVelocity: 0.8,
            options: [.curveEaseInOut, .allowUserInteraction],
            animations: {
                view.backgroundColor = konfigurasi.warnaLatar
                
                // Enhanced 3D transform with perspective
                var transform = CATransform3DIdentity
                transform.m34 = -1.0 / 800.0
                if skala > 1.0 {
                    transform = CATransform3DScale(transform, skala, skala, 1.0)
                    transform = CATransform3DRotate(transform, 0.05, 1, 0, 0)
                } else {
                    transform = CATransform3DScale(transform, skala, skala, 1.0)
                }
                view.layer.transform = transform
                
                view.layer.borderWidth = konfigurasi.sempadan.lebar
                view.layer.borderColor = konfigurasi.sempadan.warna.cgColor
                view.layer.shadowColor = konfigurasi.bayang.warna.cgColor
                view.layer.shadowOpacity = konfigurasi.bayang.kelegapan
                view.layer.shadowRadius = konfigurasi.bayang.jejari
            },
            completion: { _ in selesai?() }
        )
    }
    
    func mulakanAnimasiNeonGlow(pada view: UIView) {
        // Pulsing neon glow animation
        let animasiOpacity = CABasicAnimation(keyPath: "shadowOpacity")
        animasiOpacity.fromValue = 0.6
        animasiOpacity.toValue = 1.0
        animasiOpacity.duration = 1.5
        animasiOpacity.autoreverses = true
        animasiOpacity.repeatCount = .greatestFiniteMagnitude
        animasiOpacity.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        view.layer.add(animasiOpacity, forKey: "neonGlowOpacity")
        
        let animasiRadius = CABasicAnimation(keyPath: "shadowRadius")
        animasiRadius.fromValue = 15
        animasiRadius.toValue = 25
        animasiRadius.duration = 1.5
        animasiRadius.autoreverses = true
        animasiRadius.repeatCount = .greatestFiniteMagnitude
        animasiRadius.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        view.layer.add(animasiRadius, forKey: "neonGlowRadius")
    }
    
    func hentikanAnimasiNeonGlow(pada view: UIView) {
        view.layer.removeAnimation(forKey: "neonGlowOpacity")
        view.layer.removeAnimation(forKey: "neonGlowRadius")
    }
}

// MARK: - Pandangan Keriping Mahjong

class PandanganKeripingMahjong: UIView {
    private let bekasKandungan = UIView()
    private let pandanganImej = UIImageView()
    private let pengurusAnimasi = PengurusAnimasiKeriping()
    
    private(set) var keriping: KeripingMahjong?
    private(set) var status: StatusPandanganKeriping = .biasa
    
    weak var delegat: KeripingDelegat?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        konfigurasiAwal()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        konfigurasiAwal()
    }
    
    private func konfigurasiAwal() {
        sediakanBekas()
        sediakanPandanganImej()
        sediakanKekangan()
        aplikasiKonfigurasi(.lalai)
    }
    
    private func sediakanBekas() {
        bekasKandungan.layer.masksToBounds = true
        addSubview(bekasKandungan)
    }
    
    private func sediakanPandanganImej() {
        pandanganImej.contentMode = .scaleAspectFit
        pandanganImej.clipsToBounds = true
        bekasKandungan.addSubview(pandanganImej)
    }
    
    private func sediakanKekangan() {
        bekasKandungan.translatesAutoresizingMaskIntoConstraints = false
        pandanganImej.translatesAutoresizingMaskIntoConstraints = false
        
        let konfigurasi = KonfigurasiPandanganKeriping.lalai
        
        NSLayoutConstraint.activate([
            bekasKandungan.topAnchor.constraint(equalTo: topAnchor),
            bekasKandungan.leadingAnchor.constraint(equalTo: leadingAnchor),
            bekasKandungan.trailingAnchor.constraint(equalTo: trailingAnchor),
            bekasKandungan.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            pandanganImej.topAnchor.constraint(equalTo: bekasKandungan.topAnchor, constant: konfigurasi.padding.top),
            pandanganImej.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: konfigurasi.padding.left),
            pandanganImej.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -konfigurasi.padding.right),
            pandanganImej.bottomAnchor.constraint(equalTo: bekasKandungan.bottomAnchor, constant: -konfigurasi.padding.bottom)
        ])
    }
    
    private func aplikasiKonfigurasi(_ konfigurasi: KonfigurasiPandanganKeriping) {
        bekasKandungan.backgroundColor = konfigurasi.warnaLatar
        bekasKandungan.layer.cornerRadius = konfigurasi.sudutBulat
        bekasKandungan.layer.shadowColor = konfigurasi.bayang.warna.cgColor
        bekasKandungan.layer.shadowOpacity = konfigurasi.bayang.kelegapan
        bekasKandungan.layer.shadowRadius = konfigurasi.bayang.jejari
        bekasKandungan.layer.shadowOffset = konfigurasi.bayang.anjakan
        bekasKandungan.layer.masksToBounds = false
        bekasKandungan.layer.borderWidth = konfigurasi.sempadan.lebar
        bekasKandungan.layer.borderColor = konfigurasi.sempadan.warna.cgColor
        
        // Add subtle gradient overlay for 3D depth effect
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = bounds
        gradientLayer.cornerRadius = konfigurasi.sudutBulat
        gradientLayer.colors = [
            UIColor.white.withAlphaComponent(0.1).cgColor,
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.1).cgColor
        ]
        gradientLayer.locations = [0, 0.5, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        gradientLayer.name = "gradientOverlay"
        
        // Remove existing gradient if any
        bekasKandungan.layer.sublayers?.forEach { if $0.name == "gradientOverlay" { $0.removeFromSuperlayer() } }
        bekasKandungan.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    func tetapkanKeriping(_ keripingBaru: KeripingMahjong) {
        self.keriping = keripingBaru
        pandanganImej.image = UIImage(named: keripingBaru.namaImej)
    }
    
    func animasiPutar(completion: @escaping () -> Void) {
        status = .animasi
        pengurusAnimasi.putarPandangan(bekasKandungan) { [weak self] in
            guard let self = self else { return }
            self.status = .biasa
            completion()
            self.delegat?.keripingSelesaiAnimasi(self)
        }
    }
    
    func sorot() {
        guard status != .animasi else { return }
        status = .disorot
        pengurusAnimasi.ubahStatus(bekasKandungan, konfigurasi: .disorot, skala: 1.15)
        pengurusAnimasi.mulakanAnimasiNeonGlow(pada: bekasKandungan)
        
        // Add subtle bounce effect
        UIView.animate(withDuration: 0.2, animations: {
            self.bekasKandungan.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.bekasKandungan.transform = .identity
            }
        }
    }
    
    func nyahSorot() {
        guard status == .disorot else { return }
        status = .biasa
        pengurusAnimasi.hentikanAnimasiNeonGlow(pada: bekasKandungan)
        
        // Reset 3D transform
        var transform = CATransform3DIdentity
        transform.m34 = -1.0 / 800.0
        bekasKandungan.layer.transform = transform
        
        pengurusAnimasi.ubahStatus(bekasKandungan, konfigurasi: .lalai, skala: 1.0)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Update gradient overlay frame
        if let gradientLayer = bekasKandungan.layer.sublayers?.first(where: { $0.name == "gradientOverlay" }) as? CAGradientLayer {
            gradientLayer.frame = bekasKandungan.bounds
            gradientLayer.cornerRadius = bekasKandungan.layer.cornerRadius
        }
    }
    
    func animasiKelipPadanan(completion: @escaping () -> Void) {
        status = .animasi
        var kiraan = 0
        let jumlahKelipan = 3
        
        let pemasa = Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            
            kiraan += 1
            
            if kiraan % 2 == 1 {
                self.pengurusAnimasi.ubahStatus(self.bekasKandungan, konfigurasi: .disorot, skala: 1.1)
            } else {
                self.pengurusAnimasi.ubahStatus(self.bekasKandungan, konfigurasi: .lalai, skala: 1.0)
            }
            
            if kiraan >= jumlahKelipan * 2 {
                timer.invalidate()
                self.status = .biasa
                self.pengurusAnimasi.ubahStatus(self.bekasKandungan, konfigurasi: .lalai, skala: 1.0) {
                    completion()
                }
            }
        }
        pemasa.fire()
    }
}

