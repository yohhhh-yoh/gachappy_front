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
                    
                    // 本日発売セクション
                    ReleaseTodaySection()
                    
                    VStack {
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
}

// 本日発売セクション
struct ReleaseTodaySection: View {
    var body: some View {
        VStack(spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                Text("本日発売")
                    .font(.custom("Kiwimaru-Regular", size: 20))
                    .padding(.leading, 8)
                    .padding(.top, 8)
                
                Spacer()
                
                NavigationLink {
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
                        Color.gray
                            .cornerRadius(8)
                            .frame(width: 160, height: 160)
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.top, -8)
        }
    }
}

// 発売スケジュールビュー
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
            ForEach(Array(getNextFourWeeks().enumerated()), id: \.offset) { index, weekText in
                weekRowView(weekText: weekText)
            }
        }
    }
    
    // 週ごとの行
    @ViewBuilder
    private func weekRowView(weekText: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            weekHeaderView(weekText: weekText)
            weekItemsScrollView()
        }
    }
    
    // ヘッダー部分（週表示＋「すべて見る」）
    @ViewBuilder
    private func weekHeaderView(weekText: String) -> some View {
        HStack {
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
    }
    
    // 商品カードのスクロールビュー
    @ViewBuilder
    private func weekItemsScrollView() -> some View {

        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(0..<10, id: \.self) { _ in
                    NavigationLink {
                        ProductDetailView(
                            title: "和食これくしょん 日本の天ぷら 弐",
                            maker: "〇〇メーカー",
                            price: "1200円",
                        )
                    } label: {
                        gatyaItemCardView(
                            title: "和食これくしょん 日本の天ぷら 弐",
                            maker: "〇〇メーカー",
                            price: "1200円",
                            imageName: "albumImage"
                        )
                        .scaleEffect(0.85)
                        .frame(width: 148 * 0.85, height: 232 * 0.85)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.leading, 8)
        }
    }
}

#Preview {
    HomeView()
}
