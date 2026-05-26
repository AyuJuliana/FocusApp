//
//  ContentView.swift
//  Focus
//
//  Created by Ni Komang Ayu Juliana on 12/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            FirstScreen()
                .tabItem{
                    Label("Timer", systemImage: "watch.analog")
                }
            SecondScreen()
                .tabItem{
                    Label("Statistics", systemImage: "chart.bar.xaxis.descending")
                }
        }
    }
}

#Preview {
    ContentView()
}
