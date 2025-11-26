//
//  ProductPopularities.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/13.
//

import SwiftUI
import Foundation

// 人気ランキング
struct ProductPopularitie: Identifiable, Codable {
    let id: Int64          // 商品ID
    let name: String       // 注目度
    let updated_at:Data  // 更新時間
    
    enum CodingKeys: String, CodingKey {
        case id = "product_id"
        case name = "product_name"
        case updated_at
    }
}
