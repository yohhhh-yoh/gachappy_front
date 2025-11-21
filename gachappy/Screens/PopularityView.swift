//
//  PopularityView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/27.
//

import SwiftUI

struct PopularityView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Text("今週話題の商品")
                    .font(.custom("Kiwimaru-Regular", size: 20))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 16)
                    .padding(.top, 8)
                
                // ランキングを10回繰り返し
                ForEach(1...10, id: \.self) { rank in
                    RankingView(rank: rank)
                }
            }
        }
    }
}

struct RankingView: View {
    let rank: Int
    
    var body: some View {
        HStack(alignment: .center, spacing: 4) {
            popularityCardView(
                rank: rank,
                title: "和食これくしょん 日本の天ぷら 弐",
                maker: "〇〇メーカー",
                price: "200円",
                image: "albumImage"
            )
            .padding([.leading, .trailing],8)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 8)
        .padding(.vertical, 2)
    }
}


#Preview {
    PopularityView()
}
