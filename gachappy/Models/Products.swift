//
//  Products.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/13.
//

import SwiftUI
import Foundation

// 商品
struct Product: Codable, Identifiable {
    let id: Int64           // 商品ID
    let name: String        // 商品名
    let imageID: Int64      // 画像ID
    let productType: String     // 商品タイプ(バック側はID stringに変換してフロントへ)
    let totalVariants: Int      // 全何種
    let price: Int              // 価格
    let releaseDate: Date?      // 発売時期
    let manufacturerId: Int64   // メーカーID
    let brandId: Int64?         // ブランドID
    let seriesId: Int64?        // シリーズID
    let officialPageUrl: String?    // 商品URL
    
    enum CodingKeys: String, CodingKey {
        case id = "product_id"
        case name = "product_name"
        case imageID = "image_id"
        case productType = "product_type"
        case totalVariants = "total_variants"
        case price
        case releaseDate = "release_date"
        case manufacturerId = "manufacturer_id"
        case brandId = "brand_id"
        case seriesId = "series_id"
        case officialPageUrl = "official_page_url"
    }
}
