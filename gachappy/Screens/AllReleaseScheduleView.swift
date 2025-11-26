//
//  AllReleaseScheduleView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/11/04.
//

import SwiftUI

struct AllReleaseScheduleView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            CardGridView()
        }
        .navigationTitle("")
        .navigationBarBackButtonHidden(true)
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
                Text("発売スケジュール")
                    .font(.custom("Kiwimaru-Regular", size: 20))
            }
        }
    }
}

let columns = [
    GridItem(.adaptive(minimum: 100)),
    GridItem(.adaptive(minimum: 100))
]

struct CardGridView: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing:50) {
                ForEach(0..<10) { index in
                    gatyaItemCardView(
                        title: "和食これくしょん 日本の天ぷら 弐",
                        maker: "〇〇メーカー",
                        price: "1200円",
                        imageName: "albumImage"
                    )
                    .scaleEffect(1.2)
                }
            }
            .padding(.top, 20)
            .padding(.horizontal, 16)

        }
    }
}


#Preview {
    AllReleaseScheduleView()
}


