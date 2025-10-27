//
//  MainTabView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/27.
//

import SwiftUI

struct MainTabView: View {
    // 選択中のView
    @State private var selectedTab: TabItem = .home
    var body: some View {
        VStack(spacing: 0) {
/*           headerView(selectedTab: $selectedTab) */
            selectedTab
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            footerView(selectedTab: $selectedTab)
        }
        .background(Color("bgBodyColor"))

    }
}

#Preview {
    MainTabView()
}
