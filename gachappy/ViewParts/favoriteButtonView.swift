//
//  favoriteButtonView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/29.
//

import SwiftUI

struct FavoriteButton: View {
    @State private var isFavorite = false

    var body: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isFavorite.toggle()
            }
            print("お気に入り♡")
        } label: {
            ZStack {
                // 背景の丸
                Circle()
                    .fill(Color.white)
                    .frame(width: 44, height: 44)
                    .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 2)

                // ハートアイコン
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 22))
                    .foregroundColor(isFavorite ? Color("favoriteColor") : .gray)

            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    FavoriteButton()
}
