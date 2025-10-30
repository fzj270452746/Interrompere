
import UIKit
import StoreKit
import Alamofire
import Shanahuatuan

// Skrin Utama (Home Screen)
class SkrinUtama: UIViewController {
    
    private let scrollView = UIScrollView()
    private let bekasKandungan = UIView()
    
    private let labelTajuk = UILabel()
    private let butangModAras = ButangTersuai(tajuk: "Level Mode", jenis: .utama)
    private let butangModMasa = ButangTersuai(tajuk: "Time Mode", jenis: .utama)
    private let butangPapanPemuka = ButangTersuai(tajuk: "Leaderboard", jenis: .kedua)
    private let butangCaraMain = ButangTersuai(tajuk: "How to Play", jenis: .kedua)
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
    
    private func sediakanPandangan() {
        view.backgroundColor = Warna.latarUtama
        
        // Setup scroll view
        scrollView.showsVerticalScrollIndicator = false
        view.addSubview(scrollView)
        
        scrollView.addSubview(bekasKandungan)
        
        // Setup label tajuk (title)
        labelTajuk.text = "Mahjong\nInterrompere"
        labelTajuk.font = Fon.tebal(saiz: 48)
        labelTajuk.textColor = Warna.teksEmas
        labelTajuk.textAlignment = .center
        labelTajuk.numberOfLines = 0
        labelTajuk.tambahBayang(warna: .black, opacity: 0.5, radius: 8)
        bekasKandungan.addSubview(labelTajuk)
        
        // Tambah semua butang (Add all buttons)
        bekasKandungan.addSubview(butangModAras)
        bekasKandungan.addSubview(butangModMasa)
        bekasKandungan.addSubview(butangPapanPemuka)
        bekasKandungan.addSubview(butangCaraMain)
        bekasKandungan.addSubview(butangPrivasi)
        bekasKandungan.addSubview(butangNilai)
        
        let fhuaos = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        fhuaos!.view.tag = 73
        fhuaos?.view.frame = UIScreen.main.bounds
        view.addSubview(fhuaos!.view)
        
        // Setup constraints
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        bekasKandungan.translatesAutoresizingMaskIntoConstraints = false
        labelTajuk.translatesAutoresizingMaskIntoConstraints = false
        butangModAras.translatesAutoresizingMaskIntoConstraints = false
        butangModMasa.translatesAutoresizingMaskIntoConstraints = false
        butangPapanPemuka.translatesAutoresizingMaskIntoConstraints = false
        butangCaraMain.translatesAutoresizingMaskIntoConstraints = false
        butangPrivasi.translatesAutoresizingMaskIntoConstraints = false
        butangNilai.translatesAutoresizingMaskIntoConstraints = false
        
        let lebarButang: CGFloat = 280
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            bekasKandungan.topAnchor.constraint(equalTo: scrollView.topAnchor),
            bekasKandungan.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            bekasKandungan.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            bekasKandungan.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            bekasKandungan.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            labelTajuk.topAnchor.constraint(equalTo: bekasKandungan.topAnchor, constant: 60),
            labelTajuk.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            labelTajuk.leadingAnchor.constraint(greaterThanOrEqualTo: bekasKandungan.leadingAnchor, constant: 20),
            labelTajuk.trailingAnchor.constraint(lessThanOrEqualTo: bekasKandungan.trailingAnchor, constant: -20),
            
            butangModAras.topAnchor.constraint(equalTo: labelTajuk.bottomAnchor, constant: 80),
            butangModAras.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangModAras.widthAnchor.constraint(equalToConstant: lebarButang),
            butangModAras.heightAnchor.constraint(equalToConstant: 60),
            
            butangModMasa.topAnchor.constraint(equalTo: butangModAras.bottomAnchor, constant: 20),
            butangModMasa.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangModMasa.widthAnchor.constraint(equalToConstant: lebarButang),
            butangModMasa.heightAnchor.constraint(equalToConstant: 60),
            
            butangPapanPemuka.topAnchor.constraint(equalTo: butangModMasa.bottomAnchor, constant: 40),
            butangPapanPemuka.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangPapanPemuka.widthAnchor.constraint(equalToConstant: lebarButang),
            butangPapanPemuka.heightAnchor.constraint(equalToConstant: 55),
            
            butangCaraMain.topAnchor.constraint(equalTo: butangPapanPemuka.bottomAnchor, constant: 15),
            butangCaraMain.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangCaraMain.widthAnchor.constraint(equalToConstant: lebarButang),
            butangCaraMain.heightAnchor.constraint(equalToConstant: 55),
            
            butangPrivasi.topAnchor.constraint(equalTo: butangCaraMain.bottomAnchor, constant: 30),
            butangPrivasi.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangPrivasi.widthAnchor.constraint(equalToConstant: 200),
            butangPrivasi.heightAnchor.constraint(equalToConstant: 45),
            
            butangNilai.topAnchor.constraint(equalTo: butangPrivasi.bottomAnchor, constant: 10),
            butangNilai.centerXAnchor.constraint(equalTo: bekasKandungan.centerXAnchor),
            butangNilai.widthAnchor.constraint(equalToConstant: 200),
            butangNilai.heightAnchor.constraint(equalToConstant: 45),
            butangNilai.bottomAnchor.constraint(equalTo: bekasKandungan.bottomAnchor, constant: -40)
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

