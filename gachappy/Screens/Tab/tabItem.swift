//
//  tabItem.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/27.
//

import SwiftUI

// 画面遷移のタブ要素の定義
enum TabItem: CaseIterable {
    case home
    case popularity
    case search
    case favorite
}

extension TabItem {
    // 選択されている時の画像デザイン
    var selectedImage: Image {
        switch self {
        case .home:
            return Image("onHome")
        case .popularity:
            return Image("onPopularity")
        case .search:
            return Image("onSearch")
        case .favorite:
            return Image("onFavorite")
        }
    }
    // 選択されていない時の画像デザイン
    var unselectedImage: Image {
        switch self {
        case .home:
            return Image("home")
        case .popularity:
            return Image("popularity")
        case .search:
            return Image("search")
        case .favorite:
            return Image("favorite")
        }
    }
    // タイトル
    var title: String {
            switch self {
            case .home: return "ホーム"
            case .popularity: return "人気"
            case .search: return "検索"
            case .favorite: return "お気に入り"
            }
        }
}

// 画面遷移元を定義
extension TabItem: View {
    var body: some View {
        switch self {
        case .home:
            HomeView()
        case .popularity:
            PopularityView()
        case .search:
            SearchView()
        case .favorite:
            FavoriteView()
        }
    }

}
