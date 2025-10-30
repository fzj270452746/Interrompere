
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
        sudutBulat: 8,
        bayang: KonfigurasiLapisan.KonfigBayang(
            warna: .black,
            kelegapan: 0.2,
            jejari: 4,
            anjakan: CGSize(width: 0, height: 2)
        ),
        sempadan: KonfigurasiLapisan.KonfigSempadan(
            lebar: 1,
            warna: UIColor(white: 0.8, alpha: 1.0)
        ),
        padding: UIEdgeInsets(top: 4, left: 4, bottom: 4, right: 4)
    )
    
    static let disorot = KonfigurasiPandanganKeriping(
        warnaLatar: Warna.warnaPadanan,
        sudutBulat: 8,
        bayang: KonfigurasiLapisan.KonfigBayang(
            warna: Warna.teksEmas,
            kelegapan: 0.6,
            jejari: 8,
            anjakan: CGSize(width: 0, height: 0)
        ),
        sempadan: KonfigurasiLapisan.KonfigSempadan(
            lebar: 3,
            warna: Warna.teksEmas
        ),
        padding: UIEdgeInsets(top: 4, left: 4, bottom: 4, right: 4)
    )
}

// MARK: - Pengurus Animasi Keriping

class PengurusAnimasiKeriping {
    func putarPandangan(_ view: UIView, selesai: @escaping () -> Void) {
        let animasi = CABasicAnimation(keyPath: "transform.rotation.y")
        animasi.fromValue = 0
        animasi.toValue = Double.pi * 2
        animasi.duration = 0.5
        animasi.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        
        CATransaction.begin()
        CATransaction.setCompletionBlock(selesai)
        view.layer.add(animasi, forKey: "animasiPutaran")
        CATransaction.commit()
    }
    
    func ubahStatus(_ view: UIView, konfigurasi: KonfigurasiPandanganKeriping, skala: CGFloat = 1.0, selesai: (() -> Void)? = nil) {
        UIView.animate(
            withDuration: 0.3,
            delay: 0,
            usingSpringWithDamping: 0.7,
            initialSpringVelocity: 0.5,
            options: .curveEaseInOut,
            animations: {
                view.backgroundColor = konfigurasi.warnaLatar
                view.transform = CGAffineTransform(scaleX: skala, y: skala)
                view.layer.borderWidth = konfigurasi.sempadan.lebar
                view.layer.borderColor = konfigurasi.sempadan.warna.cgColor
                view.layer.shadowColor = konfigurasi.bayang.warna.cgColor
                view.layer.shadowOpacity = konfigurasi.bayang.kelegapan
                view.layer.shadowRadius = konfigurasi.bayang.jejari
            },
            completion: { _ in selesai?() }
        )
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
        pengurusAnimasi.ubahStatus(bekasKandungan, konfigurasi: .disorot, skala: 1.1)
    }
    
    func nyahSorot() {
        guard status == .disorot else { return }
        status = .biasa
        pengurusAnimasi.ubahStatus(bekasKandungan, konfigurasi: .lalai, skala: 1.0)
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

