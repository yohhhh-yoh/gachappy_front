//
//  headerView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/27.
//

import SwiftUI

// ヘッダーのUI設計
struct headerView: View {
    @Binding var selectedTab: TabItem
    
    var body: some View {
        HStack(spacing: 0) {
            // ホームボタン
            Button {
                selectedTab = .home
            } label: {
                Text("Gachappy")
                    .font(.custom("FredokaOne-Regular", size: 30))
                    .foregroundColor(.main)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
            }

            Spacer()

            // menu botton
            Button {
                print("アイコンが押されたよ")
            } label: {
                Image("menu")
                    .frame(width: 40, height: 40)
            }
        }
        .padding(.horizontal, 8)
        .frame(height: 60)
        .background(
            Color("bgColor")
                .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 2)
        )
        // 下部だけに線を追加
        .overlay(
            Rectangle()
                .frame(height: 1) // 線の太さ
                .foregroundColor(Color("offColor").opacity(0.3)), // 線の色
            alignment: .bottom
        )
    }
}

#Preview {
    @Previewable @State var selectedTab: TabItem = .home
    headerView(selectedTab: $selectedTab)
}
