
import UIKit

// MARK: - Konfigurasi Dialog

struct KonfigurasiDialog {
    let lebarDialog: CGFloat
    let sudutBulat: CGFloat
    let padgingLuar: UIEdgeInsets
    let jarakKandungan: CGFloat
    let tinggiButang: CGFloat
    let jarakButang: CGFloat
    let kelegapanLatar: CGFloat
    
    static let lalai = KonfigurasiDialog(
        lebarDialog: 320,
        sudutBulat: 20,
        padgingLuar: UIEdgeInsets(top: 30, left: 20, bottom: 25, right: 20),
        jarakKandungan: 20,
        tinggiButang: 50,
        jarakButang: 15,
        kelegapanLatar: 0.6
    )
}

// MARK: - Model Dialog

struct ModelDialog {
    let tajuk: String
    let mesej: String
    let tindakanButang: [(tajuk: String, penanganan: (() -> Void)?)]
}

// MARK: - Pengurus Animasi Dialog

protocol PengurusAnimasiDialogProtokol {
    func animasiMasuk(_ dialog: UIView, kandungan: UIView, selesai: (() -> Void)?)
    func animasiKeluar(_ dialog: UIView, kandungan: UIView, selesai: @escaping () -> Void)
}

class PengurusAnimasiDialog: PengurusAnimasiDialogProtokol {
    func animasiMasuk(_ dialog: UIView, kandungan: UIView, selesai: (() -> Void)?) {
        dialog.alpha = 0
        kandungan.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        
        UIView.animate(
            withDuration: 0.3,
            delay: 0,
            usingSpringWithDamping: 0.7,
            initialSpringVelocity: 0.5,
            options: .curveEaseOut,
            animations: {
                dialog.alpha = 1
                kandungan.transform = .identity
            },
            completion: { _ in selesai?() }
        )
    }
    
    func animasiKeluar(_ dialog: UIView, kandungan: UIView, selesai: @escaping () -> Void) {
        UIView.animate(
            withDuration: 0.2,
            delay: 0,
            options: .curveEaseIn,
            animations: {
                dialog.alpha = 0
                kandungan.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            },
            completion: { _ in selesai() }
        )
    }
}

// MARK: - Pembina Dialog (Dialog Builder)

class PembinaDialog {
    private var model: ModelDialog?
    private var konfigurasi: KonfigurasiDialog = .lalai
    
    func tetapkanModel(_ model: ModelDialog) -> PembinaDialog {
        self.model = model
        return self
    }
    
    func tetapkanKonfigurasi(_ konfigurasi: KonfigurasiDialog) -> PembinaDialog {
        self.konfigurasi = konfigurasi
        return self
    }
    
    func bina(dalam view: UIView) -> DialogTersuai? {
        guard let model = model else { return nil }
        let dialog = DialogTersuai(model: model, konfigurasi: konfigurasi)
        dialog.sediakanDalamPandangan(view)
        return dialog
    }
}

// MARK: - Dialog Tersuai (Custom Dialog)

class DialogTersuai: UIView {
    private let model: ModelDialog
    private let konfigurasi: KonfigurasiDialog
    private let pengurusAnimasi: PengurusAnimasiDialogProtokol
    
    private let latarGelapan = UIView()
    private let bekasKandungan = UIView()
    private let labelTajuk = UILabel()
    private let labelMesej = UILabel()
    private let tindananButang = UIStackView()
    
    init(model: ModelDialog, konfigurasi: KonfigurasiDialog = .lalai, pengurusAnimasi: PengurusAnimasiDialogProtokol = PengurusAnimasiDialog()) {
        self.model = model
        self.konfigurasi = konfigurasi
        self.pengurusAnimasi = pengurusAnimasi
        super.init(frame: .zero)
        konfigurasiPandangan()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func konfigurasiPandangan() {
        sediakanLatarGelapan()
        sediakanBekas()
        sediakanLabel()
        sediakanTindananButang()
        sediakanKekangan()
        muatkanKandungan()
    }
    
    private func sediakanLatarGelapan() {
        latarGelapan.backgroundColor = UIColor.black.withAlphaComponent(konfigurasi.kelegapanLatar)
        addSubview(latarGelapan)
    }
    
    private func sediakanBekas() {
        // Glassmorphism effect - frosted glass background
        bekasKandungan.backgroundColor = Warna.kacaLatar
        bekasKandungan.layer.cornerRadius = konfigurasi.sudutBulat
        bekasKandungan.layer.masksToBounds = false
        
        // Add blur effect (simulated with multiple layers)
        let blurLayer = CALayer()
        blurLayer.frame = CGRect(x: 0, y: 0, width: konfigurasi.lebarDialog, height: 300)
        blurLayer.backgroundColor = Warna.kacaBlur.cgColor
        blurLayer.cornerRadius = konfigurasi.sudutBulat
        bekasKandungan.layer.insertSublayer(blurLayer, at: 0)
        
        // Enhanced shadow with neon glow
        bekasKandungan.layer.shadowColor = Warna.neonEmasGlow.cgColor
        bekasKandungan.layer.shadowOpacity = 0.6
        bekasKandungan.layer.shadowRadius = 25
        bekasKandungan.layer.shadowOffset = CGSize(width: 0, height: 10)
        
        // Add border with glow
        bekasKandungan.layer.borderWidth = 2
        bekasKandungan.layer.borderColor = Warna.kacaSempadan.cgColor
        
        // Add subtle gradient overlay for depth
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            Warna.kacaLatar.cgColor,
            Warna.kacaLatarGelap.cgColor
        ]
        gradientLayer.cornerRadius = konfigurasi.sudutBulat
        gradientLayer.frame = CGRect(x: 0, y: 0, width: konfigurasi.lebarDialog, height: 300)
        gradientLayer.opacity = 0.5
        bekasKandungan.layer.insertSublayer(gradientLayer, at: 1)
        
        addSubview(bekasKandungan)
    }
    
    private func sediakanLabel() {
        labelTajuk.font = Fon.tebal(saiz: 30)
        labelTajuk.textColor = Warna.teksNeon
        labelTajuk.textAlignment = .center
        labelTajuk.numberOfLines = 0
        
        // Add text shadow for neon effect
        labelTajuk.layer.shadowColor = Warna.neonEmasGlow.cgColor
        labelTajuk.layer.shadowOpacity = 0.8
        labelTajuk.layer.shadowRadius = 5
        labelTajuk.layer.shadowOffset = CGSize(width: 0, height: 0)
        
        bekasKandungan.addSubview(labelTajuk)
        
        labelMesej.font = Fon.biasa(saiz: 18)
        labelMesej.textColor = Warna.teksUtama
        labelMesej.textAlignment = .center
        labelMesej.numberOfLines = 0
        bekasKandungan.addSubview(labelMesej)
    }
    
    private func sediakanTindananButang() {
        tindananButang.axis = .horizontal
        tindananButang.distribution = .fillEqually
        tindananButang.spacing = konfigurasi.jarakButang
        bekasKandungan.addSubview(tindananButang)
    }
    
    private func sediakanKekangan() {
        [latarGelapan, bekasKandungan, labelTajuk, labelMesej, tindananButang].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            latarGelapan.topAnchor.constraint(equalTo: topAnchor),
            latarGelapan.leadingAnchor.constraint(equalTo: leadingAnchor),
            latarGelapan.trailingAnchor.constraint(equalTo: trailingAnchor),
            latarGelapan.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            bekasKandungan.centerXAnchor.constraint(equalTo: centerXAnchor),
            bekasKandungan.centerYAnchor.constraint(equalTo: centerYAnchor),
            bekasKandungan.widthAnchor.constraint(equalToConstant: konfigurasi.lebarDialog),
            
            labelTajuk.topAnchor.constraint(equalTo: bekasKandungan.topAnchor, constant: konfigurasi.padgingLuar.top),
            labelTajuk.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: konfigurasi.padgingLuar.left),
            labelTajuk.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -konfigurasi.padgingLuar.right),
            
            labelMesej.topAnchor.constraint(equalTo: labelTajuk.bottomAnchor, constant: konfigurasi.jarakKandungan),
            labelMesej.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: konfigurasi.padgingLuar.left),
            labelMesej.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -konfigurasi.padgingLuar.right),
            
            tindananButang.topAnchor.constraint(equalTo: labelMesej.bottomAnchor, constant: konfigurasi.jarakKandungan + 10),
            tindananButang.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: konfigurasi.padgingLuar.left),
            tindananButang.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -konfigurasi.padgingLuar.right),
            tindananButang.bottomAnchor.constraint(equalTo: bekasKandungan.bottomAnchor, constant: -konfigurasi.padgingLuar.bottom),
            tindananButang.heightAnchor.constraint(equalToConstant: konfigurasi.tinggiButang)
        ])
    }
    
    private func muatkanKandungan() {
        labelTajuk.text = model.tajuk
        labelMesej.text = model.mesej
        
        for (tajuk, penanganan) in model.tindakanButang {
            let butang = ButangTersuai(tajuk: tajuk, jenis: .kecil)
            butang.addAction(UIAction { [weak self] _ in
                penanganan?()
                self?.tutup()
            }, for: .touchUpInside)
            tindananButang.addArrangedSubview(butang)
        }
    }
    
    func sediakanDalamPandangan(_ view: UIView) {
        view.addSubview(self)
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: view.topAnchor),
            leadingAnchor.constraint(equalTo: view.leadingAnchor),
            trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        pengurusAnimasi.animasiMasuk(self, kandungan: bekasKandungan, selesai: nil)
    }
    
    private func tutup() {
        pengurusAnimasi.animasiKeluar(self, kandungan: bekasKandungan) { [weak self] in
            self?.removeFromSuperview()
        }
    }
    
    // MARK: - Static Helper (Compatibility)
    
    typealias TindakanButang = () -> Void
    
    static func papar(dalam view: UIView, tajuk: String, mesej: String, butang: [(tajuk: String, tindakan: TindakanButang?)]) {
        let tindakanTukar: [(tajuk: String, penanganan: (() -> Void)?)] = butang.map { (tajuk: $0.tajuk, penanganan: $0.tindakan) }
        let model = ModelDialog(tajuk: tajuk, mesej: mesej, tindakanButang: tindakanTukar)
        let _ = PembinaDialog()
            .tetapkanModel(model)
            .bina(dalam: view)
    }
}

