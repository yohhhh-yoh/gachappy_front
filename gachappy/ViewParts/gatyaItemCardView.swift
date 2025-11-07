//
//  gatyaItemCardView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/23.
//

import SwiftUI

struct gatyaItemCardView: View {
    // カードの共通サイズを定数化
    private let cardWidth: CGFloat = 148
    private let cardHeight: CGFloat = 232
    private let cornerRadiusValue: CGFloat = 8
    
    private var imageGradient: LinearGradient {
        LinearGradient(
            gradient: Gradient(colors: [
                Color.black.opacity(0.3),
                Color.clear
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
    }
    let title: String
    let maker: String
    let price: String
    let imageName: String
    
    var body: some View {
        // カード全体のコンテナ。サイズ、白色背景、角丸、影を設定
        VStack(spacing: 0) {
            ZStack() {
                // 画像の代わりに青色の四角
                Color.gray
                    .cornerRadius(cornerRadiusValue)
                    .padding(12)
                    .frame(width: cardWidth, height: cardWidth)
                    .cornerRadius(cornerRadiusValue)
                
                Rectangle()
                    .foregroundColor(Color("ImageShadowColor"))
            }
            .frame(width: cardWidth, height: cardWidth)
            
            // 下部テキストの表示
            CardInfoView(
                title: title,
                maker: maker,
                price: price,
                cardWidth: cardWidth
            )
        }
        .background(.white)
        .cornerRadius(cornerRadiusValue)
        // 薄い影を適用
        .shadow(color: Color.black.opacity(0.2), radius: 3, x: 0, y: 2)
    }
}

// 下部テキスト部分を別構造体に分離
struct CardInfoView: View {
    let title: String
    let maker: String
    let price: String
    let cardWidth: CGFloat
    
    var body: some View {
        
        
        HStack(alignment: .top, spacing: 8) {
            VStack(spacing: 4){
                // メインタイトル
                Text(title)
                    .font(.custom("Kiwimaru-Regular", size: 12))
                    .fontWeight(.semibold)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(nil)
                    .layoutPriority(1)                 // テキストを優先して表示
                    .frame(width: cardWidth * 0.6, alignment: .leading)
                
                Text(maker)
                    .font(.custom("Kiwimaru-Regular", size: 10))
                    .lineLimit(1)
                    .frame(width: cardWidth * 0.6, alignment: .leading)
            }
            
            FavoriteButton()
                .scaleEffect(0.80)
                .frame(width: cardWidth * 0.2)
                .alignmentGuide(.top){ _ in 0}
        }
        .padding(.horizontal, 8)
        .frame(width: cardWidth)
        
        Spacer()
            .frame(height: 4)  // メーカーと金額の間に8ptの間隔を追加
        
        HStack(spacing: 4) {
            Spacer() // 日付を右端に寄せる
            Text(price)
                .font(.custom("Kiwimaru-Regular", size: 12))
                .padding(.trailing, 8)
                .padding(.bottom,6)
        }
        .frame(width: cardWidth)
    }
    
}

#Preview {
    gatyaItemCardView(
        title: "和食これくしょん 日本の天ぷら 弐",
        maker: "〇〇メーカー",
        price: "1200円",
        imageName: "albumImage"
    )
}
