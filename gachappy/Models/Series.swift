//
//  Series 2.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/13.
//

import SwiftUI
import Foundation

// シリーズ
struct Series: Identifiable, Codable {
    let id: Int64          // シリーズID
    let name: String       // シリーズ名

    enum CodingKeys: String, CodingKey {
        case id = "seriesID"
        case name = "seriesName"
    }
}
