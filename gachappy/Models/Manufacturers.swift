//
//  Manufacturers.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/13.
//

import SwiftUI
import Foundation

// メーカー
struct Manufacturer: Identifiable, Codable {
    let id: Int64               // メーカーID
    let name: String            // メーカー名
    let logo_id: Int64          //  logoID
    let official_url: String    // 公式URL

    enum CodingKeys: String, CodingKey {
        case id = "manufacturerID"
        case name = "manufacturerName"
        case logo_id = "logoID"
        case official_url = "officialURL"
    }
}
