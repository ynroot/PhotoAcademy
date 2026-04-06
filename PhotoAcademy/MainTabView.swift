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
                    Label("Categories", systemImage: "tag.fill")
                }
			TipView()
				.tabItem {
					Label("Tips", systemImage: "questionmark.circle")
				}
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
			CameraListView()
				.tabItem {
					Label("My Camera", systemImage: "camera")
				}
            
            
        }
    }
}

#Preview {
    MainTabView()
}
