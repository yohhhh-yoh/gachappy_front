//
//  popularityCradView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/28.
//

import SwiftUI

struct popularityCardView: View {
    // カードの共通サイズを定数化
    private let cardWidth: CGFloat = 380
    private let cardHeight: CGFloat = 130
    private let cornerRadiusValue: CGFloat = 8
    private let rankWidth: CGFloat = 44
    private let imageSize: CGFloat = 116
    
    let rank: Int
    let title: String
    let maker: String
    let price: String
    let image: String
    
    var body: some View {
        HStack(spacing: 0) {
            VStack{
                // ランク番号
                Text("\(rank)")
                    .font(.custom("Kiwimaru-Regular", size: 20))
                    .fontWeight(.bold)
                    .frame(width: rankWidth)
                
            }

            // 左側：画像エリア
            ZStack {
                Color.gray
                    .cornerRadius(cornerRadiusValue)
                
                Rectangle()
                    .foregroundColor(Color("ImageShadowColor"))
            }
            .frame(width: imageSize, height: imageSize)
            
            
            // 右側：テキスト情報
            popularityCardInfoView(
                title: title,
                maker: maker,
                price: price,
            )
        }
        .frame(width: cardWidth, height: cardHeight)
        .background(.white)
        .cornerRadius(cornerRadiusValue)
        .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 2)
    }
}

struct popularityCardInfoView: View {
    let title: String
    let maker: String
    let price: String
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 4) {
                VStack(alignment: .leading, spacing: 8) {
                    // メインタイトル
                    Text(title)
                        .font(.custom("Kiwimaru-Regular", size: 14))
                        .fontWeight(.semibold)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(maker)
                        .font(.custom("Kiwimaru-Regular", size: 12))
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                FavoriteButton()
                    .scaleEffect(0.80)
            }
            .padding(.leading, 12)
            .padding(.trailing, 14)
            .padding(.top, 20)
            
            Spacer()
            
            // 下部：価格
            HStack {
                Spacer()
                Text(price)
                    .font(.custom("Kiwimaru-Regular", size: 14))
                    .padding(.trailing, 20)
                    .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    popularityCardView(
        rank: 1,
        title: "和食これくしょん 日本の天ぷら 弐",
        maker: "〇〇メーカー",
        price: "200円",
        image: "albumImage"
    )
}
