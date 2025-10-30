//
//  Warna.swift
//  Interrompere
//
//  Created by Hades on 10/26/25.
//

import UIKit

// Warna Tema (Theme Colors) - Enhanced with Neon & Gradient Support
struct Warna {
    // Warna Latar Belakang (Background Colors) - Dark Theme with Gradients
    static let latarUtama = UIColor(red: 0.05, green: 0.05, blue: 0.15, alpha: 1.0)  // Deep dark blue
    static let latarKedua = UIColor(red: 0.08, green: 0.08, blue: 0.20, alpha: 1.0)  // Dark blue
    static let latarKeriping = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)  // Cream
    
    // Gradient Colors for Backgrounds - Enhanced Cyberpunk Theme
    static let gradientAtas = UIColor(red: 0.15, green: 0.05, blue: 0.3, alpha: 1.0)  // Vibrant purple
    static let gradientTengah = UIColor(red: 0.05, green: 0.15, blue: 0.3, alpha: 1.0)  // Deep blue-purple
    static let gradientBawah = UIColor(red: 0.02, green: 0.05, blue: 0.15, alpha: 1.0)  // Deep navy
    
    // Additional gradient colors for dynamic backgrounds
    static let gradientNeon1 = UIColor(red: 0.2, green: 0.05, blue: 0.35, alpha: 1.0)  // Purple-pink
    static let gradientNeon2 = UIColor(red: 0.05, green: 0.2, blue: 0.35, alpha: 1.0)  // Blue-cyan
    static let gradientNeon3 = UIColor(red: 0.1, green: 0.05, blue: 0.25, alpha: 1.0)  // Dark purple
    
    // Warna Butang (Button Colors) - Enhanced Neon Style with 3D Effect
    static let butangUtama = UIColor(red: 1.0, green: 0.25, blue: 0.5, alpha: 1.0)  // Bright neon pink
    static let butangUtamaGradient = UIColor(red: 0.85, green: 0.15, blue: 0.4, alpha: 1.0)  // Deep neon pink
    static let butangUtamaHighlight = UIColor(red: 1.0, green: 0.5, blue: 0.7, alpha: 1.0)  // Light pink highlight
    
    static let butangKedua = UIColor(red: 0.2, green: 0.85, blue: 1.0, alpha: 1.0)  // Bright neon cyan
    static let butangKeduaGradient = UIColor(red: 0.1, green: 0.65, blue: 0.95, alpha: 1.0)  // Deep neon cyan
    static let butangKeduaHighlight = UIColor(red: 0.5, green: 0.9, blue: 1.0, alpha: 1.0)  // Light cyan highlight
    
    static let butangDikunci = UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0)  // Dark gray
    
    // Warna Teks (Text Colors)
    static let teksUtama = UIColor.white
    static let teksKedua = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0)
    static let teksEmas = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
    static let teksNeon = UIColor(red: 1.0, green: 0.9, blue: 0.5, alpha: 1.0)  // Bright neon yellow
    
    // Warna Aksen (Accent Colors) - Neon Palette
    static let aksenMerah = UIColor(red: 1.0, green: 0.2, blue: 0.4, alpha: 1.0)  // Neon red
    static let aksenHijau = UIColor(red: 0.2, green: 1.0, blue: 0.5, alpha: 1.0)  // Neon green
    static let aksenBiru = UIColor(red: 0.2, green: 0.8, blue: 1.0, alpha: 1.0)  // Neon cyan
    static let aksenUngu = UIColor(red: 0.8, green: 0.2, blue: 1.0, alpha: 1.0)  // Neon purple
    static let aksenJingga = UIColor(red: 1.0, green: 0.5, blue: 0.2, alpha: 1.0)  // Neon orange
    
    // Warna Padanan (Match Colors) - Enhanced Glow
    static let warnaPadanan = UIColor(red: 1.0, green: 0.9, blue: 0.4, alpha: 0.9)  // Bright yellow glow
    static let warnaKilau = UIColor(red: 1.0, green: 1.0, blue: 0.9, alpha: 1.0)  // Bright white-yellow
    
    // Enhanced Glass Effect Colors (Glassmorphism)
    static let kacaLatar = UIColor.white.withAlphaComponent(0.15)
    static let kacaSempadan = UIColor.white.withAlphaComponent(0.3)
    static let kacaLatarGelap = UIColor.black.withAlphaComponent(0.2)
    static let kacaBlur = UIColor.white.withAlphaComponent(0.1)
    
    // Glass effect with neon tint
    static let kacaNeonMerah = UIColor(red: 1.0, green: 0.2, blue: 0.4, alpha: 0.1)
    static let kacaNeonBiru = UIColor(red: 0.2, green: 0.8, blue: 1.0, alpha: 0.1)
    
    // Enhanced Neon Glow Colors with different intensities
    static let neonMerahGlow = UIColor(red: 1.0, green: 0.2, blue: 0.4, alpha: 0.8)
    static let neonBiruGlow = UIColor(red: 0.2, green: 0.8, blue: 1.0, alpha: 0.8)
    static let neonEmasGlow = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 0.8)
    static let neonUnguGlow = UIColor(red: 0.8, green: 0.2, blue: 1.0, alpha: 0.8)
    static let neonJinggaGlow = UIColor(red: 1.0, green: 0.5, blue: 0.2, alpha: 0.8)
    
    // Stronger glow for active elements
    static let neonGlowKuat = UIColor(red: 1.0, green: 0.9, blue: 0.5, alpha: 1.0)
    static let neonGlowLemah = UIColor(red: 1.0, green: 0.9, blue: 0.5, alpha: 0.3)
    
    // Helper method to create gradient
    static func ciptaGradientLatar(untuk saiz: CGSize, arah: GradientArah = .menegak) -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.frame = CGRect(origin: .zero, size: saiz)
        
        switch arah {
        case .menegak:
            gradient.startPoint = CGPoint(x: 0.5, y: 0)
            gradient.endPoint = CGPoint(x: 0.5, y: 1)
        case .mendatar:
            gradient.startPoint = CGPoint(x: 0, y: 0.5)
            gradient.endPoint = CGPoint(x: 1, y: 0.5)
        case .serong:
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 1, y: 1)
        }
        
        gradient.colors = [
            gradientAtas.cgColor,
            gradientTengah.cgColor,
            gradientBawah.cgColor
        ]
        
        return gradient
    }
    
    // Create animated gradient background
    static func ciptaGradientAnimasi(untuk saiz: CGSize, arah: GradientArah = .menegak) -> CAGradientLayer {
        let gradient = ciptaGradientLatar(untuk: saiz, arah: arah)
        
        // Add color animation
        let animasi = CAKeyframeAnimation(keyPath: "colors")
        animasi.values = [
            [
                gradientAtas.cgColor,
                gradientTengah.cgColor,
                gradientBawah.cgColor
            ],
            [
                gradientNeon1.cgColor,
                gradientNeon2.cgColor,
                gradientNeon3.cgColor
            ],
            [
                gradientAtas.cgColor,
                gradientTengah.cgColor,
                gradientBawah.cgColor
            ]
        ]
        animasi.keyTimes = [0, 0.5, 1]
        animasi.duration = 10.0
        animasi.repeatCount = .greatestFiniteMagnitude
        animasi.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        gradient.add(animasi, forKey: "colorAnimation")
        
        return gradient
    }
    
    // Create neon glow effect
    static func ciptaNeonGlow(warna: UIColor, radius: CGFloat = 15) -> [CGColor] {
        return [
            warna.withAlphaComponent(0.3).cgColor,
            warna.withAlphaComponent(0.6).cgColor,
            warna.withAlphaComponent(0.9).cgColor,
            warna.cgColor
        ]
    }
    
    enum GradientArah {
        case menegak  // Vertical
        case mendatar  // Horizontal
        case serong  // Diagonal
    }
}

// Fon (Fonts)
struct Fon {
    static func tebal(saiz: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: saiz, weight: .bold)
    }
    
    static func sederhana(saiz: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: saiz, weight: .medium)
    }
    
    static func biasa(saiz: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: saiz, weight: .regular)
    }
    
    static func ringan(saiz: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: saiz, weight: .light)
    }
}

