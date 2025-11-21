//
//  HomeView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/27.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                
                VStack(spacing: 12) {
                    HStack(alignment: .firstTextBaseline){
                        Text("本日発売")
                            .font(.custom("Kiwimaru-Regular", size: 20))
                            .padding(.leading, 8)
                            .padding(.top, 8)
                        
                        Spacer()
                        
                        
                        NavigationLink { // ページに飛ばす
                            ReleaseTodayView()
                        } label: {
                            Text("すべて見る＞")
                                .font(.custom("Kiwimaru-Regular", size: 12))
                                .foregroundColor(.lightText)
                        }
                        .padding(.trailing, 8)
                        
                        
                    }
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(0..<10) { index in
                                // 画像の代わりに青色の四角
                                Color.gray
                                    .cornerRadius(8)
                                    .frame(width: 160, height: 160)
                                    .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.top, -8)
                    
                    HStack {
                        Text("発売スケジュール")
                            .font(.custom("Kiwimaru-Regular", size: 20))
                            .padding(.leading, 8)
                        Spacer()
                    }
                    
                    ReleaseScheduleView()
                        .padding(.top, -12)
                    
                }
            }
        }
    }
}

struct ReleaseScheduleView: View {
    // 今週から4週間分の週情報を取得する関数
    private func getNextFourWeeks() -> [String] {
        let calendar = Calendar.current
        let now = Date()
        var weekTexts: [String] = []
        
        for weekOffset in 0..<4 {
            // 今日から週単位で日付を進める
            guard let targetDate = calendar.date(byAdding: .weekOfYear, value: weekOffset, to: now) else {
                continue
            }
            
            let month = calendar.component(.month, from: targetDate)
            let weekOfMonth = calendar.component(.weekOfMonth, from: targetDate)
            
            weekTexts.append("\(month)月第\(weekOfMonth)週より")
        }
        
        return weekTexts
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(getNextFourWeeks(), id: \.self) { weekText in
                HStack() {
                    // 週の表示
                    Text(weekText)
                        .font(.custom("Kiwimaru-Regular", size: 16))
                        .foregroundColor(.lightText)
                        .padding(.leading, 8)
                    
                    Spacer()
                    
                    NavigationLink {
                        AllReleaseScheduleView()
                    } label: {
                        Text("すべて見る＞")
                            .font(.custom("Kiwimaru-Regular", size: 12))
                            .foregroundColor(.lightText)
                    }
                    .padding(.trailing, 8)
                    
                    
                }
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(0..<10) { _ in
                            gatyaItemCardView(
                                title: "和食これくしょん 日本の天ぷら 弐",
                                maker: "〇〇メーカー",
                                price: "1200円",
                                imageName: "albumImage"
                            )
                            .scaleEffect(0.85)
                            .frame(width: 148 * 0.85, height: 232 * 0.85)  // レイアウトサイズも縮小
                        }
                    }
                    .padding(.leading, 8)
                }
                
            }
        }
    }
}

#Preview {
    HomeView()
}
