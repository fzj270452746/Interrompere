//
//  Warna.swift
//  Interrompere
//
//  Created by Hades on 10/26/25.
//

import UIKit

// Warna Tema (Theme Colors)
struct Warna {
    // Warna Latar Belakang (Background Colors)
    static let latarUtama = UIColor(red: 0.11, green: 0.38, blue: 0.29, alpha: 1.0)  // Dark green
    static let latarKedua = UIColor(red: 0.15, green: 0.47, blue: 0.36, alpha: 1.0)  // Medium green
    static let latarKeriping = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)  // Cream
    
    // Warna Butang (Button Colors)
    static let butangUtama = UIColor(red: 0.85, green: 0.26, blue: 0.22, alpha: 1.0)  // Red
    static let butangKedua = UIColor(red: 0.93, green: 0.71, blue: 0.13, alpha: 1.0)  // Gold
    static let butangDikunci = UIColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1.0)  // Gray
    
    // Warna Teks (Text Colors)
    static let teksUtama = UIColor.white
    static let teksKedua = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0)
    static let teksEmas = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
    
    // Warna Aksen (Accent Colors)
    static let aksenMerah = UIColor(red: 0.93, green: 0.26, blue: 0.21, alpha: 1.0)
    static let aksenHijau = UIColor(red: 0.30, green: 0.69, blue: 0.31, alpha: 1.0)
    static let aksenBiru = UIColor(red: 0.13, green: 0.59, blue: 0.95, alpha: 1.0)
    
    // Warna Padanan (Match Colors)
    static let warnaPadanan = UIColor(red: 1.0, green: 0.92, blue: 0.23, alpha: 0.8)
    static let warnaKilau = UIColor(red: 1.0, green: 1.0, blue: 0.8, alpha: 1.0)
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

