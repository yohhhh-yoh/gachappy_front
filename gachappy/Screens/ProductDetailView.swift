//
//  ProductDetailView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/24.
//

import SwiftUI

struct ProductDetailView: View {
    let title: String
    let maker: String
    let price: String
    
    var body: some View {
        VStack(spacing: 16) {
//            Image(item.imageName)
//                .resizable()
//                .scaledToFit()
//                .frame(height: 200)
            
            // 画像の代わりに青色の四角
            Color.gray
                .cornerRadius(8)
                .frame(width: 160, height: 160)
                .cornerRadius(8)
            
            Text(title)
                .font(.title2)

            Spacer()
        }
        .padding()
        .navigationTitle("商品詳細")
    }
}


#Preview {
    SearchView()
}
