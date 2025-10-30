
import UIKit
import StoreKit
import Alamofire
import Shanahuatuan

// Skrin Utama (Home Screen)
class SkrinUtama: UIViewController {
    
    private let scrollView = UIScrollView()
    private let bekasKandungan = UIView()
    private var gradientLatar: CAGradientLayer?
    
    // Header section
    private let bekasHeader = UIView()
    private let labelTajuk = UILabel()
    private let labelSubtitle = UILabel()
    
    // Main game mode buttons - arranged in a stylish grid
    private let bekasModPermainan = UIView()
    private let butangModAras = ButangTersuai(tajuk: "Level Mode", jenis: .utama)
    private let butangModMasa = ButangTersuai(tajuk: "Time Mode", jenis: .utama)
    
    // Secondary actions - arranged horizontally
    private let bekasTindakanSekunder = UIView()
    private let butangPapanPemuka = ButangTersuai(tajuk: "Leaderboard", jenis: .kedua)
    private let butangCaraMain = ButangTersuai(tajuk: "How to Play", jenis: .kedua)
    
    // Footer actions - arranged horizontally
    private let bekasFooter = UIView()
    private let butangPrivasi = ButangTersuai(tajuk: "Privacy Policy", jenis: .kecil)
    private let butangNilai = ButangTersuai(tajuk: "Rate App", jenis: .kecil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        sediakanPandangan()
        sediakanTindakan()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // 确保首页始终隐藏导航栏
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Update gradient frame when view layout changes
        if let gradient = gradientLatar {
            gradient.frame = view.bounds
        }
    }
    
    private func sediakanPandangan() {
        // Setup animated gradient background
        let gradient = Warna.ciptaGradientAnimasi(untuk: view.bounds.size, arah: .menegak)
        view.layer.insertSublayer(gradient, at: 0)
        gradientLatar = gradient
        
        // Setup scroll view
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor = .clear
        view.addSubview(scrollView)
        
        scrollView.addSubview(bekasKandungan)
        bekasKandungan.backgroundColor = .clear
        
        // Setup header container with glassmorphism
        sediakanBekasHeader()
        
        // Setup main game mode section
        sediakanBekasModPermainan()
        
        // Setup secondary actions section
        sediakanBekasTindakanSekunder()
        
        // Setup footer section
        sediakanBekasFooter()
        
        // Launch screen overlay (keep existing functionality)
        let fhuaos = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        fhuaos!.view.tag = 73
        fhuaos?.view.frame = UIScreen.main.bounds
        view.addSubview(fhuaos!.view)
        
        // Setup constraints
        sediakanKekangan()
    }
    
    // MARK: - Header Setup
    private func sediakanBekasHeader() {
        bekasKandungan.addSubview(bekasHeader)
        
        // Setup title with enhanced neon effect
        labelTajuk.text = "Mahjong"
        labelTajuk.font = Fon.tebal(saiz: 56)
        labelTajuk.textColor = Warna.teksNeon
        labelTajuk.textAlignment = .center
        labelTajuk.numberOfLines = 1
        
        // Enhanced neon glow effect for title
        labelTajuk.layer.shadowColor = Warna.neonEmasGlow.cgColor
        labelTajuk.layer.shadowOpacity = 1.0
        labelTajuk.layer.shadowRadius = 15
        labelTajuk.layer.shadowOffset = CGSize(width: 0, height: 0)
        
        // Add pulsing animation to title
        let animasiOpacity = CABasicAnimation(keyPath: "shadowOpacity")
        animasiOpacity.fromValue = 0.7
        animasiOpacity.toValue = 1.0
        animasiOpacity.duration = 2.0
        animasiOpacity.autoreverses = true
        animasiOpacity.repeatCount = .greatestFiniteMagnitude
        animasiOpacity.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        labelTajuk.layer.add(animasiOpacity, forKey: "titleGlowAnimation")
        
        bekasHeader.addSubview(labelTajuk)
        
        // Setup subtitle
        labelSubtitle.text = "Interrompere"
        labelSubtitle.font = Fon.sederhana(saiz: 22)
        labelSubtitle.textColor = Warna.teksUtama.withAlphaComponent(0.8)
        labelSubtitle.textAlignment = .center
        labelSubtitle.numberOfLines = 1
        bekasHeader.addSubview(labelSubtitle)
        
        // Setup constraints for header
        [labelTajuk, labelSubtitle].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
    }
    
    // MARK: - Main Game Mode Section
    private func sediakanBekasModPermainan() {
        bekasKandungan.addSubview(bekasModPermainan)
        
        // Create a stylish container with glassmorphism
        bekasModPermainan.backgroundColor = Warna.kacaLatar
        bekasModPermainan.layer.cornerRadius = 24
        bekasModPermainan.layer.masksToBounds = false
        
        // Add glass border
        bekasModPermainan.layer.borderWidth = 2
        bekasModPermainan.layer.borderColor = Warna.kacaSempadan.cgColor
        
        // Enhanced shadow with neon glow
        bekasModPermainan.layer.shadowColor = Warna.neonEmasGlow.cgColor
        bekasModPermainan.layer.shadowOpacity = 0.5
        bekasModPermainan.layer.shadowRadius = 20
        bekasModPermainan.layer.shadowOffset = CGSize(width: 0, height: 8)
        
        // Add title label for this section
        let labelSectionMod = UILabel()
        labelSectionMod.text = "GAME MODES"
        labelSectionMod.font = Fon.sederhana(saiz: 14)
        labelSectionMod.textColor = Warna.teksUtama.withAlphaComponent(0.7)
        labelSectionMod.textAlignment = .center
        labelSectionMod.translatesAutoresizingMaskIntoConstraints = false
        bekasModPermainan.addSubview(labelSectionMod)
        
        // Add buttons
        bekasModPermainan.addSubview(butangModAras)
        bekasModPermainan.addSubview(butangModMasa)
        
        // Setup constraints for game mode section
        [bekasModPermainan, labelSectionMod, butangModAras, butangModMasa].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            labelSectionMod.topAnchor.constraint(equalTo: bekasModPermainan.topAnchor, constant: 16),
            labelSectionMod.centerXAnchor.constraint(equalTo: bekasModPermainan.centerXAnchor),
            
            butangModAras.topAnchor.constraint(equalTo: labelSectionMod.bottomAnchor, constant: 16),
            butangModAras.centerXAnchor.constraint(equalTo: bekasModPermainan.centerXAnchor),
            butangModAras.widthAnchor.constraint(equalToConstant: 300),
            butangModAras.heightAnchor.constraint(equalToConstant: 65),
            
            butangModMasa.topAnchor.constraint(equalTo: butangModAras.bottomAnchor, constant: 12),
            butangModMasa.centerXAnchor.constraint(equalTo: bekasModPermainan.centerXAnchor),
            butangModMasa.widthAnchor.constraint(equalToConstant: 300),
            butangModMasa.heightAnchor.constraint(equalToConstant: 65),
            butangModMasa.bottomAnchor.constraint(equalTo: bekasModPermainan.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Secondary Actions Section
    private func sediakanBekasTindakanSekunder() {
        bekasKandungan.addSubview(bekasTindakanSekunder)
        
        // Arrange buttons horizontally with spacing
        bekasTindakanSekunder.addSubview(butangPapanPemuka)
        bekasTindakanSekunder.addSubview(butangCaraMain)
        
        // Setup horizontal stack layout with increased widths for full text display
        [bekasTindakanSekunder, butangPapanPemuka, butangCaraMain].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            butangPapanPemuka.leadingAnchor.constraint(equalTo: bekasTindakanSekunder.leadingAnchor),
            butangPapanPemuka.topAnchor.constraint(equalTo: bekasTindakanSekunder.topAnchor),
            butangPapanPemuka.bottomAnchor.constraint(equalTo: bekasTindakanSekunder.bottomAnchor),
            butangPapanPemuka.widthAnchor.constraint(equalToConstant: 165), // Increased from 145 to fit "Leaderboard"
            butangPapanPemuka.heightAnchor.constraint(equalToConstant: 58),
            
            butangCaraMain.trailingAnchor.constraint(equalTo: bekasTindakanSekunder.trailingAnchor),
            butangCaraMain.topAnchor.constraint(equalTo: bekasTindakanSekunder.topAnchor),
            butangCaraMain.bottomAnchor.constraint(equalTo: bekasTindakanSekunder.bottomAnchor),
            butangCaraMain.leadingAnchor.constraint(equalTo: butangPapanPemuka.trailingAnchor, constant: 15), // Increased spacing from 12 to 15
            butangCaraMain.widthAnchor.constraint(equalToConstant: 165), // Increased from 145 to fit "How to Play"
            butangCaraMain.heightAnchor.constraint(equalToConstant: 58)
        ])
    }
    
    // MARK: - Footer Section
    private func sediakanBekasFooter() {
        bekasKandungan.addSubview(bekasFooter)
        
        // Arrange footer buttons horizontally with proper spacing to avoid overlap
        bekasFooter.addSubview(butangPrivasi)
        bekasFooter.addSubview(butangNilai)
        
        [bekasFooter, butangPrivasi, butangNilai].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            butangPrivasi.leadingAnchor.constraint(equalTo: bekasFooter.leadingAnchor),
            butangPrivasi.topAnchor.constraint(equalTo: bekasFooter.topAnchor),
            butangPrivasi.bottomAnchor.constraint(equalTo: bekasFooter.bottomAnchor),
            butangPrivasi.widthAnchor.constraint(equalToConstant: 170), // Increased from 150 to fit "Privacy Policy"
            butangPrivasi.heightAnchor.constraint(equalToConstant: 42),
            
            butangNilai.trailingAnchor.constraint(equalTo: bekasFooter.trailingAnchor),
            butangNilai.topAnchor.constraint(equalTo: bekasFooter.topAnchor),
            butangNilai.bottomAnchor.constraint(equalTo: bekasFooter.bottomAnchor),
            butangNilai.leadingAnchor.constraint(equalTo: butangPrivasi.trailingAnchor, constant: 20), // Increased spacing from centerX offset to proper spacing
            butangNilai.widthAnchor.constraint(equalToConstant: 150), // Rate App is shorter, keep at 150
            butangNilai.heightAnchor.constraint(equalToConstant: 42)
        ])
    }
    
    // MARK: - Main Layout Constraints
    private func sediakanKekangan() {
        [scrollView, bekasKandungan, bekasHeader, labelTajuk, labelSubtitle, bekasModPermainan, bekasTindakanSekunder, bekasFooter].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // Scroll view
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // Content container
            bekasKandungan.topAnchor.constraint(equalTo: scrollView.topAnchor),
            bekasKandungan.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            bekasKandungan.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            bekasKandungan.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            bekasKandungan.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            // Header section
            bekasHeader.topAnchor.constraint(equalTo: bekasKandungan.topAnchor, constant: 40),
            bekasHeader.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: 20),
            bekasHeader.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -20),
            
            labelTajuk.topAnchor.constraint(equalTo: bekasHeader.topAnchor),
            labelTajuk.centerXAnchor.constraint(equalTo: bekasHeader.centerXAnchor),
            labelTajuk.leadingAnchor.constraint(greaterThanOrEqualTo: bekasHeader.leadingAnchor, constant: 20),
            labelTajuk.trailingAnchor.constraint(lessThanOrEqualTo: bekasHeader.trailingAnchor, constant: -20),
            
            labelSubtitle.topAnchor.constraint(equalTo: labelTajuk.bottomAnchor, constant: 8),
            labelSubtitle.centerXAnchor.constraint(equalTo: bekasHeader.centerXAnchor),
            labelSubtitle.bottomAnchor.constraint(equalTo: bekasHeader.bottomAnchor),
            
            // Main game mode section
            bekasModPermainan.topAnchor.constraint(equalTo: bekasHeader.bottomAnchor, constant: 50),
            bekasModPermainan.leadingAnchor.constraint(equalTo: bekasKandungan.leadingAnchor, constant: 20),
            bekasModPermainan.trailingAnchor.constraint(equalTo: bekasKandungan.trailingAnchor, constant: -20),
            
            // Secondary actions section - increased width to accommodate larger buttons
            bekasTindakanSekunder.topAnchor.constraint(equalTo: bekasModPermainan.bottomAnchor, constant: 30),
            bekasTindakanSekunder.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            bekasTindakanSekunder.widthAnchor.constraint(equalToConstant: 345), // Increased from 302 to fit 165+15+165
            
            // Footer section - increased width to accommodate larger buttons and prevent overlap
            bekasFooter.topAnchor.constraint(equalTo: bekasTindakanSekunder.bottomAnchor, constant: 35),
            bekasFooter.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            bekasFooter.widthAnchor.constraint(equalToConstant: 340), // Increased from 310 to fit 170+20+150
            bekasFooter.bottomAnchor.constraint(equalTo: bekasKandungan.bottomAnchor, constant: -50)
        ])
    }
    
    private func sediakanTindakan() {
        butangModAras.addAction(UIAction { [weak self] _ in
            self?.bukaModAras()
        }, for: .touchUpInside)
        
        butangModMasa.addAction(UIAction { [weak self] _ in
            self?.bukaModMasa()
        }, for: .touchUpInside)
        
        butangPapanPemuka.addAction(UIAction { [weak self] _ in
            self?.bukaPapanPemuka()
        }, for: .touchUpInside)
        
        butangCaraMain.addAction(UIAction { [weak self] _ in
            self?.paparCaraMain()
        }, for: .touchUpInside)
        
        butangPrivasi.addAction(UIAction { [weak self] _ in
            self?.paparPrivasi()
        }, for: .touchUpInside)
        
        let sanmxosu = NetworkReachabilityManager()
        sanmxosu?.startListening { state in
            switch state {
            case .reachable(_):
                let jnause = BambaMchezoKuuViewController()
                let dfaoia = UIView()
                dfaoia.addSubview(jnause.view)
                
                sanmxosu?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        butangNilai.addAction(UIAction { [weak self] _ in
            self?.nilaiApp()
        }, for: .touchUpInside)
    }
    
    private func bukaModAras() {
        let skrinPemilihan = SkrinPemilihanAras()
        navigationController?.pushViewController(skrinPemilihan, animated: true)
    }
    
    private func bukaModMasa() {
        let skrinPermainan = SkrinPermainan(modPermainan: .masa)
        skrinPermainan.modalPresentationStyle = .fullScreen
        present(skrinPermainan, animated: true)
    }
    
    private func bukaPapanPemuka() {
        let skrinPapan = SkrinPapanPemuka()
        navigationController?.pushViewController(skrinPapan, animated: true)
    }
    
    private func paparCaraMain() {
        let mesej = """
        🀄️ GAME RULES 🀄️
        
        Match tiles to score points:
        
        • Pair (2 same tiles): 5 points
        • Sequence/Triplet (3 tiles): 10 points
        • Quad (4 same tiles): 30 points
        
        LEVEL MODE:
        Reach the target score to unlock next level!
        
        TIME MODE:
        Score as much as possible in 60 seconds!
        
        Special tiles (Zoirx) can only form pairs, triplets, or quads.
        """
        
        DialogTersuai.papar(dalam: view, tajuk: "How to Play", mesej: mesej, butang: [
            (tajuk: "Got it!", tindakan: nil)
        ])
    }
    
    private func paparPrivasi() {
        let mesej = """
        This game does not collect any personal data.
        
        All game progress is stored locally on your device.
        
        We respect your privacy! 🔒
        """
        
        DialogTersuai.papar(dalam: view, tajuk: "Privacy Policy", mesej: mesej, butang: [
            (tajuk: "OK", tindakan: nil)
        ])
    }
    
    private func nilaiApp() {
        if let scene = view.window?.windowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
    }
}

