//
//  LatarGradientDinamik.swift
//  Interrompere
//
//  Created for enhanced UI design
//

import UIKit

// MARK: - Dynamic Gradient Background View

class LatarGradientDinamik: UIView {
    private var gradientLayer: CAGradientLayer!
    private var animasiLayer: CAAnimationGroup?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        sediakanGradient()
        mulakanAnimasi()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        sediakanGradient()
        mulakanAnimasi()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
    
    private func sediakanGradient() {
        gradientLayer = Warna.ciptaGradientLatar(untuk: bounds.size, arah: .menegak)
        layer.insertSublayer(gradientLayer, at: 0)
    }
    
    private func mulakanAnimasi() {
        // Subtle color animation
        let animasiWarna = CAKeyframeAnimation(keyPath: "colors")
        animasiWarna.values = [
            [
                Warna.gradientAtas.cgColor,
                Warna.gradientTengah.cgColor,
                Warna.gradientBawah.cgColor
            ],
            [
                UIColor(red: 0.15, green: 0.05, blue: 0.25, alpha: 1.0).cgColor,
                UIColor(red: 0.08, green: 0.15, blue: 0.25, alpha: 1.0).cgColor,
                UIColor(red: 0.03, green: 0.08, blue: 0.15, alpha: 1.0).cgColor
            ],
            [
                Warna.gradientAtas.cgColor,
                Warna.gradientTengah.cgColor,
                Warna.gradientBawah.cgColor
            ]
        ]
        animasiWarna.keyTimes = [0, 0.5, 1]
        animasiWarna.duration = 8.0
        animasiWarna.repeatCount = .greatestFiniteMagnitude
        animasiWarna.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        
        gradientLayer.add(animasiWarna, forKey: "animasiWarna")
    }
}

// MARK: - Floating Particles Background

class LatarZarahTerapung: UIView {
    private var zarahLapisan: [UIView] = []
    private var pemasa: Timer?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        ciptaZarah()
        mulakanAnimasi()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        ciptaZarah()
        mulakanAnimasi()
    }
    
    private func ciptaZarah() {
        let bilanganZarah = 15
        
        for _ in 0..<bilanganZarah {
            let saiz = CGFloat.random(in: 3...8)
            let zarah = UIView(frame: CGRect(x: 0, y: 0, width: saiz, height: saiz))
            
            // Random position
            zarah.center = CGPoint(
                x: CGFloat.random(in: 0...bounds.width),
                y: CGFloat.random(in: 0...bounds.height)
            )
            
            // Random color from neon palette
            let warnaNeon = [
                Warna.neonMerahGlow,
                Warna.neonBiruGlow,
                Warna.neonEmasGlow,
                Warna.aksenUngu.withAlphaComponent(0.4),
                Warna.aksenJingga.withAlphaComponent(0.4)
            ].randomElement() ?? Warna.neonBiruGlow
            
            zarah.backgroundColor = warnaNeon
            zarah.layer.cornerRadius = saiz / 2
            zarah.alpha = CGFloat.random(in: 0.3...0.7)
            
            // Add glow effect
            zarah.layer.shadowColor = warnaNeon.cgColor
            zarah.layer.shadowOpacity = 0.8
            zarah.layer.shadowRadius = 5
            zarah.layer.shadowOffset = .zero
            
            addSubview(zarah)
            zarahLapisan.append(zarah)
        }
    }
    
    private func mulakanAnimasi() {
        pemasa = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            self?.animasiZarah()
        }
    }
    
    private func animasiZarah() {
        for zarah in zarahLapisan {
            // Slow floating movement
            let anjakanX = CGFloat.random(in: -1...1)
            let anjakanY = CGFloat.random(in: -1...1)
            
            var pusatBaru = zarah.center
            pusatBaru.x += anjakanX
            pusatBaru.y += anjakanY
            
            // Keep within bounds
            pusatBaru.x = max(0, min(bounds.width, pusatBaru.x))
            pusatBaru.y = max(0, min(bounds.height, pusatBaru.y))
            
            zarah.center = pusatBaru
            
            // Subtle pulse animation
            if Int.random(in: 0...100) < 5 {
                UIView.animate(withDuration: 0.5, animations: {
                    zarah.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
                    zarah.alpha = min(1.0, zarah.alpha + 0.1)
                }) { _ in
                    UIView.animate(withDuration: 0.5) {
                        zarah.transform = .identity
                        zarah.alpha = max(0.3, zarah.alpha - 0.1)
                    }
                }
            }
        }
    }
    
    deinit {
        pemasa?.invalidate()
    }
}

