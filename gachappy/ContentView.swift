//
//  ContentView.swift
//  gachappy
//
//  Created by 陽 •̀ω•́ on 2025/10/23.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image("home")
                .resizable()
                .frame(width: 200, height: 200)
            Text("Hello, world!")
            .foregroundStyle(Color("Color"))
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
