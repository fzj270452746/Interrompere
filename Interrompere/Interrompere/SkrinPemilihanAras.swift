//
//  SkrinPemilihanAras.swift
//  Interrompere
//
//  Created by Hades on 10/26/25.
//

import UIKit

// Skrin Pemilihan Aras (Level Selection Screen)
class SkrinPemilihanAras: UIViewController {
    
    private var semuaAras: [Aras] = []
    private let collectionView: UICollectionView
    private let labelTajuk = UILabel()
    
    init() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 15
        layout.minimumLineSpacing = 15
        layout.sectionInset = UIEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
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
        navigationItem.title = "Select Level"
        
        // Setup collection view
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(SelAras.self, forCellWithReuseIdentifier: "SelAras")
        view.addSubview(collectionView)
        
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func muatData() {
        semuaAras = PengurusData.dikongsi.muatAras()
        collectionView.reloadData()
    }
}

// MARK: - UICollectionViewDelegate, UICollectionViewDataSource
extension SkrinPemilihanAras: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return semuaAras.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SelAras", for: indexPath) as! SelAras
        let aras = semuaAras[indexPath.item]
        cell.konfigurasikan(dengan: aras)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let lebarTersedia = view.bounds.width - 40 - 45  // margins and spacing
        let lebarSel = lebarTersedia / 4
        return CGSize(width: lebarSel, height: lebarSel * 1.2)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let aras = semuaAras[indexPath.item]
        
        if aras.dikunciTerbuka {
            let skrinPermainan = SkrinPermainan(modPermainan: .aras(aras))
            skrinPermainan.modalPresentationStyle = .fullScreen
            present(skrinPermainan, animated: true)
        } else {
            view.animasiGoyang()
        }
    }
}

// MARK: - Sel Aras (Level Cell)
class SelAras: UICollectionViewCell {
    
    private let labelNombor = UILabel()
    private let labelSasaran = UILabel()
    private let imejKunci = UIImageView()
    private let bekasLatar = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        sediakanPandangan()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        sediakanPandangan()
    }
    
    private func sediakanPandangan() {
        // Setup bekas latar
        bekasLatar.tetapkanSudutBulat(12)
        bekasLatar.tambahBayang(warna: .black, opacity: 0.3, radius: 6)
        bekasLatar.tambahSempadan(lebar: 2, warna: Warna.teksEmas)
        contentView.addSubview(bekasLatar)
        
        // Setup label nombor
        labelNombor.font = Fon.tebal(saiz: 32)
        labelNombor.textAlignment = .center
        bekasLatar.addSubview(labelNombor)
        
        // Setup label sasaran
        labelSasaran.font = Fon.biasa(saiz: 13)
        labelSasaran.textAlignment = .center
        labelSasaran.numberOfLines = 2
        bekasLatar.addSubview(labelSasaran)
        
        // Setup imej kunci
        imejKunci.contentMode = .scaleAspectFit
        imejKunci.tintColor = Warna.teksUtama
        bekasLatar.addSubview(imejKunci)
        
        // Setup constraints
        bekasLatar.translatesAutoresizingMaskIntoConstraints = false
        labelNombor.translatesAutoresizingMaskIntoConstraints = false
        labelSasaran.translatesAutoresizingMaskIntoConstraints = false
        imejKunci.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            bekasLatar.topAnchor.constraint(equalTo: contentView.topAnchor),
            bekasLatar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            bekasLatar.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            bekasLatar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            labelNombor.centerXAnchor.constraint(equalTo: bekasLatar.centerXAnchor),
            labelNombor.centerYAnchor.constraint(equalTo: bekasLatar.centerYAnchor, constant: -18),
            
            labelSasaran.topAnchor.constraint(equalTo: labelNombor.bottomAnchor, constant: 4),
            labelSasaran.leadingAnchor.constraint(equalTo: bekasLatar.leadingAnchor, constant: 5),
            labelSasaran.trailingAnchor.constraint(equalTo: bekasLatar.trailingAnchor, constant: -5),
            
            imejKunci.centerXAnchor.constraint(equalTo: bekasLatar.centerXAnchor),
            imejKunci.centerYAnchor.constraint(equalTo: bekasLatar.centerYAnchor),
            imejKunci.widthAnchor.constraint(equalToConstant: 30),
            imejKunci.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
    
    func konfigurasikan(dengan aras: Aras) {
        labelNombor.text = "\(aras.nomborAras)"
        labelSasaran.text = "Target:\n\(aras.sasaranSkor) pts"
        
        if aras.dikunciTerbuka {
            bekasLatar.backgroundColor = Warna.butangKedua
            labelNombor.textColor = Warna.teksKedua
            labelSasaran.textColor = Warna.teksKedua
            imejKunci.isHidden = true
            labelNombor.isHidden = false
            labelSasaran.isHidden = false
        } else {
            bekasLatar.backgroundColor = Warna.butangDikunci
            labelNombor.textColor = Warna.teksUtama
            labelSasaran.textColor = Warna.teksUtama
            imejKunci.isHidden = false
            labelNombor.isHidden = true
            labelSasaran.isHidden = true
            
            // Create lock icon using SF Symbols
            if #available(iOS 13.0, *) {
                imejKunci.image = UIImage(systemName: "lock.fill")
            }
        }
    }
}

