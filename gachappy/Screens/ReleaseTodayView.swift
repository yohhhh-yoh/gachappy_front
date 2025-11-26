//
//  ReleaseTodayView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/04.
//

import SwiftUI

struct ReleaseTodayView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            ReleaseTodayCardGridView()
        }
        .navigationTitle("")
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(
                    action: {
                        dismiss()
                    }, label: {
                        Image("arrowBack")
                            .frame(width: 24, height: 24)
                    }
                ).tint(.orange)
            }
            
            ToolbarItem(placement: .principal) { // 中央配置
                Text("本日発売")
                    .font(.custom("Kiwimaru-Regular", size: 20))
            }
        }
    }
}

let releaseTodaycolumns = [
    GridItem(.flexible()),
    GridItem(.flexible())
]

struct ReleaseTodayCardGridView: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: releaseTodaycolumns, spacing: 60) {
                ForEach(0..<10) { index in
                    gatyaItemCardView(
                        title: "和食これくしょん 日本の天ぷら 弐",
                        maker: "〇〇メーカー",
                        price: "1200円",
                        imageName: "albumImage"
                    )
                    .scaleEffect(1.1)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
        }
    }
}


#Preview {
    ReleaseTodayView()
}


