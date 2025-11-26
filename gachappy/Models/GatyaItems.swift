//
//  GatyaItems.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/13.
//

import SwiftUI
import Foundation

// 商品
struct GatyaItems: Codable, Identifiable {
    let id: Int64           // 商品ID
    let title: String       // 商品名
    let imageID: Int64      // 画像ID
    let productType: String // 商品タイプ
    let totalVariants: Int  // 全何種
    let price: Int          // 価格
    let releaseDate: Date?  // 発売時期
    let manufacturer: String
    let brand: String
    let series: String
    let officialPageUrl: String? // 商品URL
    
    enum CodingKeys: String, CodingKey {
        case id = "product_id"
        case title = "product_name"
        case imageID = "image_id"
        case productType = "product_type"
        case totalVariants = "total_variants"
        case price
        case releaseDate = "release_date"
        case manufacturer
        case brand
        case series
        case officialPageUrl = "official_page_url"
    }
    
    // ダミーデータ
    static let sampleItems: [GatyaItems] = [
        GatyaItems(
            id: 1,
            title: "和食これくしょん 日本の天ぷら 弐",
            imageID: 1,
            productType: "capsule",
            totalVariants: 5,
            price: 200,
            releaseDate: nil,
            manufacturer: "〇〇メーカー",
            brand: "ブランド名",
            series: "シリーズ名",
            officialPageUrl: nil
        ),
        GatyaItems(
            id: 2,
            title: "和食これくしょん 日本のお寿司 弐",
            imageID: 2,
            productType: "capsule",
            totalVariants: 3,
            price: 180,
            releaseDate: nil,
            manufacturer: "△△メーカー",
            brand: "ブランド名",
            series: "シリーズ名",
            officialPageUrl: nil
        ),
        // 必要に応じて増やせる
    ]
}
