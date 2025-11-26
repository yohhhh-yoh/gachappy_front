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
    private let cardHeight: CGFloat = 224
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
                //                Image(imageName)
                //                    .resizable()
                //                    .scaledToFill()
                //                    .clipped()
                // 画像の代わりに青色の四角
                Color.blue
                    .cornerRadius(cornerRadiusValue)
                    .padding(12)
                    .frame(width: cardWidth, height: cardWidth)
                    .cornerRadius(cornerRadiusValue)

                
                Rectangle()
                    .foregroundColor(Color("ImageShadowColor"))
                
            }
            .frame(width: cardWidth, height: cardWidth)
            
            // 下部テキストの表示
            VStack(alignment: .leading, spacing: 4) {
                // メインタイトル
                Text(title)
                    .font(.caption2)
                    .fontWeight(.semibold)
                
                
                Text(maker)
                    .font(.caption2)
                
                HStack {
                    Spacer() // 日付を右端に寄せる
                    Text(price)
                        .font(.caption2)
                }
                
            }
            // テキスト部分のパディング（上下左右）
            .padding([.leading, .trailing, .bottom], 8)
            .padding(.top, 0)
            .frame(maxWidth: .infinity) // 幅いっぱいに広げる
        }
        .frame(width: cardWidth, height: cardHeight)
        .background(.white)
        .cornerRadius(cornerRadiusValue)
        // 薄い影を適用
        .shadow(color: Color.black.opacity(0.2), radius: 3, x: 0, y: 2)
    }
}


#Preview {
    gatyaItemCardView(
        title: "和食これくしょん 日本の天ぷら 弐",
        maker: "〇〇メーカー",
        price: "300円",
        imageName: "albumImage",
    )
}
