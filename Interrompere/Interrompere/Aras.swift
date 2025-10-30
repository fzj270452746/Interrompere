//
//  Aras.swift
//  Interrompere
//
//  Created by Hades on 10/26/25.
//

import Foundation

// MARK: - Model Aras (Level Model)

struct Aras: Codable, Identifiable {
    let id: UUID
    let nomborAras: Int
    let sasaranSkor: Int
    var dikunciTerbuka: Bool
    var skorTertinggi: Int
    
    init(id: UUID = UUID(), nomborAras: Int, sasaranSkor: Int, dikunciTerbuka: Bool = false, skorTertinggi: Int = 0) {
        self.id = id
        self.nomborAras = nomborAras
        self.sasaranSkor = sasaranSkor
        self.dikunciTerbuka = dikunciTerbuka
        self.skorTertinggi = skorTertinggi
    }
    
    var statusTerbuka: StatusAras {
        return dikunciTerbuka ? .terbuka : .terkunci
    }
    
    var peratusanKemajuan: Double {
        guard sasaranSkor > 0 else { return 0 }
        return min(Double(skorTertinggi) / Double(sasaranSkor), 1.0) * 100
    }
    
    func sudahLengkap() -> Bool {
        return skorTertinggi >= sasaranSkor
    }
}

enum StatusAras {
    case terbuka
    case terkunci
}

// MARK: - Model Rekod Skor (Score Record Model)

struct RekodSkor: Codable, Identifiable {
    let id: UUID
    let nilaiSkor: Int
    let capMasa: Date
    let jenisPermainan: String
    
    var skor: Int { nilaiSkor }
    var tarikhMasa: Date { capMasa }
    var modPermainan: String { jenisPermainan }
    
    init(id: UUID = UUID(), skor: Int, tarikhMasa: Date = Date(), modPermainan: String = "Time Mode") {
        self.id = id
        self.nilaiSkor = skor
        self.capMasa = tarikhMasa
        self.jenisPermainan = modPermainan
    }
    
    var formatTarikh: String {
        let pemformat = DateFormatter()
        pemformat.dateStyle = .short
        pemformat.timeStyle = .short
        return pemformat.string(from: capMasa)
    }
}

