//
//  ProductTypes.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/07.
//

import SwiftUI
import Foundation

// 商品タイプ
struct ProductType: Identifiable, Codable {
    let id: Int64          // タイプID
    let name: String       // 商品タイプ名（例：キーホルダー、缶バッチ）

    enum CodingKeys: String, CodingKey {
        case id = "productTypeID"
        case name = "productTypeName"
    }
}
