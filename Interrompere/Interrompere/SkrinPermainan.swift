//
//  SkrinPermainan.swift
//  Interrompere
//
//  Created by Hades on 10/26/25.
//

import UIKit

// Mod Permainan (Game Mode)
enum ModPermainan {
    case aras(Aras)
    case masa
}

// Skrin Permainan (Game Screen)
class SkrinPermainan: UIViewController {
    
    private let modPermainan: ModPermainan
    private var pengurusPermainan: PengurusPermainan!
    
    private let bekasAtas = UIView()
    private let labelInfoAras = UILabel()
    private let labelSkorSemasa = UILabel()
    private let labelSasaran = UILabel()
    private let labelMasa = UILabel()
    
    private let bekasGrid = UIView()
    private var pandanganKeriping: [[PandanganKeripingMahjong]] = []
    private var gradientLatar: CAGradientLayer?
    
    private let butangPutar = ButangTersuai(tajuk: "Rotate", jenis: .utama)
    private let butangKeluar = ButangTersuai(tajuk: "Exit", jenis: .kecil)
    
    private var pemasa: Timer?
    private var masaBaki: Int = 60
    private var sedangMemproses: Bool = false
    private var permainanBermula: Bool = false
    private var kiraMundurPermulaan: Int = 3
    
    init(modPermainan: ModPermainan) {
        self.modPermainan = modPermainan
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        pengurusPermainan = PengurusPermainan(saizGrid: 5)
        sediakanPandangan()
        sediakanGrid()
        sediakanTindakan()
        
        // Mulakan permainan
        if case .masa = modPermainan {
            mulakanKiraMundurPermulaan()
        } else {
            paparKeripingAwal()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        pemasa?.invalidate()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Update gradient frame when view layout changes
        if let gradient = gradientLatar {
            gradient.frame = view.bounds
        }
        
        // Update grid gradient overlay frame
        if let gridGradientOverlay = bekasGrid.layer.sublayers?.first(where: { $0.name == "gridGradientOverlay" }) as? CAGradientLayer {
            gridGradientOverlay.frame = bekasGrid.bounds
        }
        
        // Update top container gradient overlay frame
        if let topGradientOverlay = bekasAtas.layer.sublayers?.first(where: { $0.name == "topGradientOverlay" }) as? CAGradientLayer {
            topGradientOverlay.frame = bekasAtas.bounds
        }
    }
    
    private func sediakanPandangan() {
        // Setup animated gradient background
        let gradient = Warna.ciptaGradientAnimasi(untuk: view.bounds.size, arah: .menegak)
        view.layer.insertSublayer(gradient, at: 0)
        gradientLatar = gradient
        
        // Setup bekas atas (top container) with glassmorphism effect
        bekasAtas.backgroundColor = Warna.kacaLatar
        bekasAtas.layer.cornerRadius = 20
        bekasAtas.layer.masksToBounds = false
        
        // Add glass border
        bekasAtas.layer.borderWidth = 2
        bekasAtas.layer.borderColor = Warna.kacaSempadan.cgColor
        
        // Enhanced shadow with neon glow
        bekasAtas.layer.shadowColor = Warna.neonEmasGlow.cgColor
        bekasAtas.layer.shadowOpacity = 0.6
        bekasAtas.layer.shadowRadius = 20
        bekasAtas.layer.shadowOffset = CGSize(width: 0, height: 8)
        
        // Add subtle gradient overlay
        let gradientOverlay = CAGradientLayer()
        gradientOverlay.colors = [
            Warna.kacaLatar.cgColor,
            Warna.kacaLatarGelap.cgColor
        ]
        gradientOverlay.cornerRadius = 20
        gradientOverlay.opacity = 0.5
        gradientOverlay.name = "topGradientOverlay"
        bekasAtas.layer.insertSublayer(gradientOverlay, at: 0)
        
        view.addSubview(bekasAtas)
        
        // Setup label info
        switch modPermainan {
        case .aras(let aras):
            labelInfoAras.text = "Level \(aras.nomborAras)"
            labelInfoAras.font = Fon.tebal(saiz: 24)
            labelInfoAras.textColor = Warna.teksUtama
            labelInfoAras.textAlignment = .center
            bekasAtas.addSubview(labelInfoAras)
            
            labelSasaran.text = "Target: \(aras.sasaranSkor)"
            labelSasaran.font = Fon.sederhana(saiz: 20)
            labelSasaran.textColor = Warna.teksNeon
            labelSasaran.textAlignment = .center
            
            // Add subtle glow to target label
            labelSasaran.layer.shadowColor = Warna.neonEmasGlow.cgColor
            labelSasaran.layer.shadowOpacity = 0.6
            labelSasaran.layer.shadowRadius = 5
            labelSasaran.layer.shadowOffset = CGSize(width: 0, height: 0)
            
            bekasAtas.addSubview(labelSasaran)
            
        case .masa:
            labelInfoAras.text = "Time Mode"
            labelInfoAras.font = Fon.tebal(saiz: 24)
            labelInfoAras.textColor = Warna.teksUtama
            labelInfoAras.textAlignment = .center
            bekasAtas.addSubview(labelInfoAras)
            
            labelMasa.text = "⏱ 60s"
            labelMasa.font = Fon.tebal(saiz: 26)
            labelMasa.textColor = Warna.teksNeon
            labelMasa.textAlignment = .center
            
            // Add neon glow effect to timer
            labelMasa.layer.shadowColor = Warna.neonBiruGlow.cgColor
            labelMasa.layer.shadowOpacity = 1.0
            labelMasa.layer.shadowRadius = 10
            labelMasa.layer.shadowOffset = CGSize(width: 0, height: 0)
            
            bekasAtas.addSubview(labelMasa)
        }
        
        labelSkorSemasa.text = "Score: 0"
        labelSkorSemasa.font = Fon.tebal(saiz: 32)
        labelSkorSemasa.textColor = Warna.teksNeon
        labelSkorSemasa.textAlignment = .center
        
        // Add neon glow effect to score
        labelSkorSemasa.layer.shadowColor = Warna.neonEmasGlow.cgColor
        labelSkorSemasa.layer.shadowOpacity = 1.0
        labelSkorSemasa.layer.shadowRadius = 10
        labelSkorSemasa.layer.shadowOffset = CGSize(width: 0, height: 0)
        
        bekasAtas.addSubview(labelSkorSemasa)
        
        // Setup bekas grid with glassmorphism effect
        bekasGrid.backgroundColor = Warna.kacaLatar
        bekasGrid.layer.cornerRadius = 20
        bekasGrid.layer.masksToBounds = false
        
        // Add glass border
        bekasGrid.layer.borderWidth = 2
        bekasGrid.layer.borderColor = Warna.kacaSempadan.cgColor
        
        // Enhanced shadow with neon glow
        bekasGrid.layer.shadowColor = Warna.neonBiruGlow.cgColor
        bekasGrid.layer.shadowOpacity = 0.7
        bekasGrid.layer.shadowRadius = 25
        bekasGrid.layer.shadowOffset = CGSize(width: 0, height: 10)
        
        // Add subtle gradient overlay
        let gridGradientOverlay = CAGradientLayer()
        gridGradientOverlay.colors = [
            Warna.kacaLatar.cgColor,
            Warna.kacaLatarGelap.cgColor
        ]
        gridGradientOverlay.cornerRadius = 20
        gridGradientOverlay.opacity = 0.4
        gridGradientOverlay.name = "gridGradientOverlay"
        bekasGrid.layer.insertSublayer(gridGradientOverlay, at: 0)
        
        view.addSubview(bekasGrid)
        
        // Setup butang
        view.addSubview(butangPutar)
        view.addSubview(butangKeluar)
        
        // Setup constraints
        bekasAtas.translatesAutoresizingMaskIntoConstraints = false
        labelInfoAras.translatesAutoresizingMaskIntoConstraints = false
        labelSkorSemasa.translatesAutoresizingMaskIntoConstraints = false
        bekasGrid.translatesAutoresizingMaskIntoConstraints = false
        butangPutar.translatesAutoresizingMaskIntoConstraints = false
        butangKeluar.translatesAutoresizingMaskIntoConstraints = false
        
        var constraints = [
            bekasAtas.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            bekasAtas.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            bekasAtas.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            labelInfoAras.topAnchor.constraint(equalTo: bekasAtas.topAnchor, constant: 15),
            labelInfoAras.centerXAnchor.constraint(equalTo: bekasAtas.centerXAnchor),
            
            labelSkorSemasa.topAnchor.constraint(equalTo: labelInfoAras.bottomAnchor, constant: 10),
            labelSkorSemasa.centerXAnchor.constraint(equalTo: bekasAtas.centerXAnchor),
            
            bekasGrid.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bekasGrid.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            bekasGrid.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            bekasGrid.heightAnchor.constraint(equalTo: bekasGrid.widthAnchor),
            
            butangPutar.topAnchor.constraint(equalTo: bekasGrid.bottomAnchor, constant: 30),
            butangPutar.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            butangPutar.widthAnchor.constraint(equalToConstant: 200),
            butangPutar.heightAnchor.constraint(equalToConstant: 55),
            
            butangKeluar.topAnchor.constraint(equalTo: butangPutar.bottomAnchor, constant: 15),
            butangKeluar.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            butangKeluar.widthAnchor.constraint(equalToConstant: 120),
            butangKeluar.heightAnchor.constraint(equalToConstant: 40)
        ]
        
        switch modPermainan {
        case .aras:
            labelSasaran.translatesAutoresizingMaskIntoConstraints = false
            constraints.append(contentsOf: [
                labelSasaran.topAnchor.constraint(equalTo: labelSkorSemasa.bottomAnchor, constant: 5),
                labelSasaran.centerXAnchor.constraint(equalTo: bekasAtas.centerXAnchor),
                labelSasaran.bottomAnchor.constraint(equalTo: bekasAtas.bottomAnchor, constant: -15)
            ])
            
        case .masa:
            labelMasa.translatesAutoresizingMaskIntoConstraints = false
            constraints.append(contentsOf: [
                labelMasa.topAnchor.constraint(equalTo: labelSkorSemasa.bottomAnchor, constant: 5),
                labelMasa.centerXAnchor.constraint(equalTo: bekasAtas.centerXAnchor),
                labelMasa.bottomAnchor.constraint(equalTo: bekasAtas.bottomAnchor, constant: -15)
            ])
        }
        
        NSLayoutConstraint.activate(constraints)
    }
    
    private func sediakanGrid() {
        let saizGrid = 5
        let padding: CGFloat = 10
        
        for baris in 0..<saizGrid {
            var barisanPandangan: [PandanganKeripingMahjong] = []
            
            for lajur in 0..<saizGrid {
                let pandanganKerip = PandanganKeripingMahjong()
                bekasGrid.addSubview(pandanganKerip)
                pandanganKerip.translatesAutoresizingMaskIntoConstraints = false
                barisanPandangan.append(pandanganKerip)
            }
            
            pandanganKeriping.append(barisanPandangan)
        }
        
        // Setup constraints untuk grid
        let lebarBekas = view.bounds.width * 0.9 - (padding * 2)
        let saizSel = (lebarBekas - (CGFloat(saizGrid - 1) * 8)) / CGFloat(saizGrid)
        
        for baris in 0..<saizGrid {
            for lajur in 0..<saizGrid {
                let pandangan = pandanganKeriping[baris][lajur]
                
                NSLayoutConstraint.activate([
                    pandangan.widthAnchor.constraint(equalToConstant: saizSel),
                    pandangan.heightAnchor.constraint(equalToConstant: saizSel),
                    pandangan.leadingAnchor.constraint(equalTo: bekasGrid.leadingAnchor, constant: padding + (saizSel + 8) * CGFloat(lajur)),
                    pandangan.topAnchor.constraint(equalTo: bekasGrid.topAnchor, constant: padding + (saizSel + 8) * CGFloat(baris))
                ])
            }
        }
    }
    
    private func sediakanTindakan() {
        butangPutar.addAction(UIAction { [weak self] _ in
            self?.putarKeriping()
        }, for: .touchUpInside)
        
        butangKeluar.addAction(UIAction { [weak self] _ in
            self?.keluarPermainan()
        }, for: .touchUpInside)
    }
    
    private func paparKeripingAwal() {
        let semuaKeriping = pengurusPermainan.dapatkanSemuaKeriping()
        
        for baris in 0..<semuaKeriping.count {
            for lajur in 0..<semuaKeriping[baris].count {
                let keriping = semuaKeriping[baris][lajur]
                pandanganKeriping[baris][lajur].tetapkanKeriping(keriping)
            }
        }
    }
    
    private func mulakanKiraMundurPermulaan() {
        butangPutar.isEnabled = false
        
        let labelKiraMundur = UILabel()
        labelKiraMundur.font = Fon.tebal(saiz: 100)
        labelKiraMundur.textColor = Warna.teksEmas
        labelKiraMundur.textAlignment = .center
        labelKiraMundur.text = "\(kiraMundurPermulaan)"
        view.addSubview(labelKiraMundur)
        
        labelKiraMundur.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            labelKiraMundur.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            labelKiraMundur.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        let pemasa = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] timer in
            guard let self = self else { return }
            
            self.kiraMundurPermulaan -= 1
            
            if self.kiraMundurPermulaan > 0 {
                labelKiraMundur.text = "\(self.kiraMundurPermulaan)"
                labelKiraMundur.animasiMelantun(completion: nil)
            } else {
                timer.invalidate()
                labelKiraMundur.removeFromSuperview()
                self.mulakanPermainan()
            }
        }
        
        labelKiraMundur.animasiMelantun(completion: nil)
    }
    
    private func mulakanPermainan() {
        permainanBermula = true
        butangPutar.isEnabled = true
        
        // Putar sekali untuk permulaan
        putarKeriping()
        
        // Mulakan pemasa untuk mod masa
        if case .masa = modPermainan {
            pemasa = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
                self?.kemaKiniMasa()
            }
        }
    }
    
    private func putarKeriping() {
        guard !sedangMemproses else { return }
        sedangMemproses = true
        butangPutar.isEnabled = false
        
        // Animasi putar semua keriping
        var animasiSelesai = 0
        let jumlahKeriping = 25
        
        for baris in 0..<5 {
            for lajur in 0..<5 {
                let pandangan = pandanganKeriping[baris][lajur]
                let kelewatan = Double.random(in: 0...0.3)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + kelewatan) {
                    pandangan.animasiPutar {
                        animasiSelesai += 1
                        
                        if animasiSelesai == jumlahKeriping {
                            self.selesaiPutar()
                        }
                    }
                }
            }
        }
    }
    
    private func selesaiPutar() {
        // Kemas kini keriping
        let keripingBaru = pengurusPermainan.putarKeriping()
        
        for baris in 0..<keripingBaru.count {
            for lajur in 0..<keripingBaru[baris].count {
                let keriping = keripingBaru[baris][lajur]
                pandanganKeriping[baris][lajur].tetapkanKeriping(keriping)
            }
        }
        
        // Periksa padanan
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.periksaPadanan()
        }
    }
    
    private func periksaPadanan() {
        let semuaPadanan = pengurusPermainan.periksaSemuaPadanan()
        
        if !semuaPadanan.isEmpty {
            // Kira jumlah skor
            let jumlahSkor = semuaPadanan.reduce(0) { $0 + $1.skor }
            
            // Sorot semua padanan dengan efek
            for padanan in semuaPadanan {
                for kedudukan in padanan.kedudukan {
                    let pandangan = pandanganKeriping[kedudukan.baris][kedudukan.lajur]
                    pandangan.sorot()
                    
                    // Tambah efek kilau
                    KesakanZarah.ciptaKilau(pada: pandangan, tempoh: 0.8)
                    
                    // Tambah percikan untuk gangzi
                    if padanan.jenis == .gangzi {
                        let pusat = view.convert(pandangan.center, from: bekasGrid)
                        KesakanZarah.ciptaPercikan(pada: pusat, dalam: view)
                    }
                }
            }
            
            // Tunggu sebentar kemudian kemas kini skor
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                // Nyahsorot
                for padanan in semuaPadanan {
                    for kedudukan in padanan.kedudukan {
                        let pandangan = self.pandanganKeriping[kedudukan.baris][kedudukan.lajur]
                        pandangan.nyahSorot()
                    }
                }
                
                // Kemas kini skor
                self.pengurusPermainan.tambahSkor(jumlahSkor)
                self.kemaKiniPaparanSkor()
                
                // Periksa sama ada mencapai sasaran
                self.periksaSasaran()
                
                self.sedangMemproses = false
                self.butangPutar.isEnabled = true
            }
        } else {
            sedangMemproses = false
            butangPutar.isEnabled = true
        }
    }
    
    private func kemaKiniPaparanSkor() {
        labelSkorSemasa.text = "Score: \(pengurusPermainan.skorSemasa)"
        
        // Enhanced animation with pulse and glow
        UIView.animate(withDuration: 0.2, animations: {
            self.labelSkorSemasa.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
            self.labelSkorSemasa.layer.shadowRadius = 15
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: [], animations: {
                self.labelSkorSemasa.transform = .identity
                self.labelSkorSemasa.layer.shadowRadius = 10
            })
        }
    }
    
    private func periksaSasaran() {
        if case .aras(let aras) = modPermainan {
            if pengurusPermainan.skorSemasa >= aras.sasaranSkor {
                tamatkanPermainanBerjaya()
            }
        }
    }
    
    private func kemaKiniMasa() {
        masaBaki -= 1
        labelMasa.text = "⏱ \(masaBaki)s"
        
        // Tukar warna apabila masa hampir habis
        if masaBaki <= 10 {
            labelMasa.textColor = Warna.aksenMerah
            labelMasa.animasiSkala(dari: 1.0, ke: 1.1, tempoh: 0.5)
        }
        
        if masaBaki <= 0 {
            pemasa?.invalidate()
            tamatkanModMasa()
        }
    }
    
    private func tamatkanPermainanBerjaya() {
        pemasa?.invalidate()
        butangPutar.isEnabled = false
        
        // Tambah efek konfeti
        KesakanZarah.ciptaKonfeti(dalam: view)
        
        // Simpan kemajuan
        if case .aras(let aras) = modPermainan {
            PengurusData.dikongsi.kemaKiniAras(nomborAras: aras.nomborAras, skorBaru: pengurusPermainan.skorSemasa)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                DialogTersuai.papar(dalam: self.view, tajuk: "🎉 Congratulations! 🎉", mesej: "You completed Level \(aras.nomborAras)!\n\nScore: \(self.pengurusPermainan.skorSemasa)\n\nNext level unlocked!", butang: [
                    (tajuk: "Continue", tindakan: { [weak self] in
                        self?.dismiss(animated: true)
                    })
                ])
            }
        }
    }
    
    private func tamatkanModMasa() {
        butangPutar.isEnabled = false
        
        // Simpan skor
        PengurusData.dikongsi.simpanSkorMasa(pengurusPermainan.skorSemasa)
        
        DialogTersuai.papar(dalam: view, tajuk: "⏰ Time's Up! ⏰", mesej: "Your final score:\n\n\(pengurusPermainan.skorSemasa) points", butang: [
            (tajuk: "Replay", tindakan: { [weak self] in
                self?.mulakanSemula()
            }),
            (tajuk: "Close", tindakan: { [weak self] in
                self?.dismiss(animated: true)
            })
        ])
    }
    
    private func mulakanSemula() {
        // Reset semua state
        pemasa?.invalidate()
        pemasa = nil
        masaBaki = 60
        sedangMemproses = false
        permainanBermula = false
        kiraMundurPermulaan = 3
        
        // Reset pengurus permainan
        pengurusPermainan = PengurusPermainan(saizGrid: 5)
        
        // Reset paparan
        labelSkorSemasa.text = "Score: 0"
        labelMasa.text = "⏱ 60s"
        labelMasa.textColor = Warna.teksNeon
        
        // Mulakan permainan baru
        mulakanKiraMundurPermulaan()
    }
    
    private func keluarPermainan() {
        DialogTersuai.papar(dalam: view, tajuk: "Exit Game?", mesej: "Are you sure you want to quit?", butang: [
            (tajuk: "Yes", tindakan: { [weak self] in
                self?.pemasa?.invalidate()
                self?.dismiss(animated: true)
            }),
            (tajuk: "No", tindakan: nil)
        ])
    }
}

