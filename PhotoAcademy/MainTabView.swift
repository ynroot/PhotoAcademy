//
//  MainTabView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
            
            CameraView(camera: CameraModel.example)
                .tabItem {
                    Label("My Camera", systemImage: "camera")
                }
            
        }
    }
}

#Preview {
    MainTabView()
}
