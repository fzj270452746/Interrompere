

import UIKit

// Skrin Papan Pemuka (Leaderboard Screen)
class SkrinPapanPemuka: UIViewController {
    
    private var semuaRekod: [RekodSkor] = []
    private let tableView = UITableView()
    private let labelKosong = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        sediakanPandangan()
        muatData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
        muatData()
    }
    
    private func sediakanPandangan() {
        view.backgroundColor = Warna.latarUtama
        
        // Setup navigation bar
        navigationItem.title = "Leaderboard"
        
        // Setup table view
        tableView.backgroundColor = .clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(SelRekodSkor.self, forCellReuseIdentifier: "SelRekodSkor")
        tableView.separatorStyle = .none
        tableView.contentInset = UIEdgeInsets(top: 20, left: 0, bottom: 20, right: 0)
        view.addSubview(tableView)
        
        // Setup label kosong
        labelKosong.text = "No scores yet!\n\nPlay Time Mode to set a score."
        labelKosong.font = Fon.sederhana(saiz: 20)
        labelKosong.textColor = Warna.teksUtama
        labelKosong.textAlignment = .center
        labelKosong.numberOfLines = 0
        labelKosong.isHidden = true
        view.addSubview(labelKosong)
        
        // Setup constraints
        tableView.translatesAutoresizingMaskIntoConstraints = false
        labelKosong.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            labelKosong.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            labelKosong.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            labelKosong.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            labelKosong.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    private func muatData() {
        semuaRekod = PengurusData.dikongsi.muatSemuaSkorMasa()
        tableView.reloadData()
        
        labelKosong.isHidden = !semuaRekod.isEmpty
        tableView.isHidden = semuaRekod.isEmpty
    }
}

// MARK: - UITableViewDelegate, UITableViewDataSource
extension SkrinPapanPemuka: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return semuaRekod.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SelRekodSkor", for: indexPath) as! SelRekodSkor
        let rekod = semuaRekod[indexPath.row]
        cell.konfigurasikan(dengan: rekod, kedudukan: indexPath.row + 1)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}

// MARK: - Sel Rekod Skor (Score Record Cell)
class SelRekodSkor: UITableViewCell {
    
    private let bekasLatar = UIView()
    private let labelKedudukan = UILabel()
    private let labelSkor = UILabel()
    private let labelTarikh = UILabel()
    private let imejPingat = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        sediakanPandangan()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        sediakanPandangan()
    }
    
    private func sediakanPandangan() {
        backgroundColor = .clear
        selectionStyle = .none
        
        // Setup bekas latar
        bekasLatar.backgroundColor = Warna.latarKeriping
        bekasLatar.tetapkanSudutBulat(12)
        bekasLatar.tambahBayang(warna: .black, opacity: 0.2, radius: 6)
        contentView.addSubview(bekasLatar)
        
        // Setup label kedudukan
        labelKedudukan.font = Fon.tebal(saiz: 28)
        labelKedudukan.textAlignment = .center
        bekasLatar.addSubview(labelKedudukan)
        
        // Setup imej pingat
        imejPingat.contentMode = .scaleAspectFit
        bekasLatar.addSubview(imejPingat)
        
        // Setup label skor
        labelSkor.font = Fon.tebal(saiz: 32)
        labelSkor.textColor = Warna.teksKedua
        labelSkor.textAlignment = .center
        bekasLatar.addSubview(labelSkor)
        
        // Setup label tarikh
        labelTarikh.font = Fon.biasa(saiz: 14)
        labelTarikh.textColor = UIColor.gray
        labelTarikh.textAlignment = .center
        bekasLatar.addSubview(labelTarikh)
        
        // Setup constraints
        bekasLatar.translatesAutoresizingMaskIntoConstraints = false
        labelKedudukan.translatesAutoresizingMaskIntoConstraints = false
        imejPingat.translatesAutoresizingMaskIntoConstraints = false
        labelSkor.translatesAutoresizingMaskIntoConstraints = false
        labelTarikh.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            bekasLatar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            bekasLatar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            bekasLatar.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            bekasLatar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            labelKedudukan.leadingAnchor.constraint(equalTo: bekasLatar.leadingAnchor, constant: 20),
            labelKedudukan.centerYAnchor.constraint(equalTo: bekasLatar.centerYAnchor),
            labelKedudukan.widthAnchor.constraint(equalToConstant: 50),
            
            imejPingat.leadingAnchor.constraint(equalTo: bekasLatar.leadingAnchor, constant: 15),
            imejPingat.centerYAnchor.constraint(equalTo: bekasLatar.centerYAnchor),
            imejPingat.widthAnchor.constraint(equalToConstant: 40),
            imejPingat.heightAnchor.constraint(equalToConstant: 40),
            
            labelSkor.centerXAnchor.constraint(equalTo: bekasLatar.centerXAnchor),
            labelSkor.centerYAnchor.constraint(equalTo: bekasLatar.centerYAnchor, constant: -8),
            
            labelTarikh.topAnchor.constraint(equalTo: labelSkor.bottomAnchor, constant: 4),
            labelTarikh.centerXAnchor.constraint(equalTo: bekasLatar.centerXAnchor)
        ])
    }
    
    func konfigurasikan(dengan rekod: RekodSkor, kedudukan: Int) {
        labelSkor.text = "\(rekod.skor) pts"
        
        // Format tarikh
        let pemformatTarikh = DateFormatter()
        pemformatTarikh.dateStyle = .medium
        pemformatTarikh.timeStyle = .short
        labelTarikh.text = pemformatTarikh.string(from: rekod.tarikhMasa)
        
        // Tetapkan warna dan pingat berdasarkan kedudukan
        switch kedudukan {
        case 1:
            bekasLatar.backgroundColor = UIColor(red: 1.0, green: 0.92, blue: 0.65, alpha: 1.0) // Gold
            labelKedudukan.textColor = UIColor(red: 0.85, green: 0.65, blue: 0.13, alpha: 1.0)
            labelKedudukan.isHidden = true
            imejPingat.isHidden = false
            imejPingat.text = "🥇"
            
        case 2:
            bekasLatar.backgroundColor = UIColor(red: 0.88, green: 0.88, blue: 0.88, alpha: 1.0) // Silver
            labelKedudukan.textColor = UIColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1.0)
            labelKedudukan.isHidden = true
            imejPingat.isHidden = false
            imejPingat.text = "🥈"
            
        case 3:
            bekasLatar.backgroundColor = UIColor(red: 0.91, green: 0.70, blue: 0.52, alpha: 1.0) // Bronze
            labelKedudukan.textColor = UIColor(red: 0.72, green: 0.45, blue: 0.20, alpha: 1.0)
            labelKedudukan.isHidden = true
            imejPingat.isHidden = false
            imejPingat.text = "🥉"
            
        default:
            bekasLatar.backgroundColor = Warna.latarKeriping
            labelKedudukan.text = "#\(kedudukan)"
            labelKedudukan.textColor = Warna.teksKedua
            labelKedudukan.isHidden = false
            imejPingat.isHidden = true
        }
    }
}

// Extension untuk UIImageView untuk teks
extension UIImageView {
    var text: String? {
        get { return nil }
        set {
            guard let text = newValue else { return }
            
            // Gunakan saiz tetap untuk emoji
            let size = CGSize(width: 40, height: 40)
            let label = UILabel(frame: CGRect(origin: .zero, size: size))
            label.text = text
            label.font = UIFont.systemFont(ofSize: 35)
            label.textAlignment = .center
            
            // Pastikan saiz tidak kosong sebelum membuat context
            guard size.width > 0 && size.height > 0 else { return }
            
            UIGraphicsBeginImageContextWithOptions(size, false, 0)
            guard let context = UIGraphicsGetCurrentContext() else {
                UIGraphicsEndImageContext()
                return
            }
            
            label.layer.render(in: context)
            let img = UIGraphicsGetImageFromCurrentImageContext()
            UIGraphicsEndImageContext()
            
            self.image = img
        }
    }
}

