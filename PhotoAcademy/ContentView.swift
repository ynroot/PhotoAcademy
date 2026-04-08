import SwiftUI

struct ContentView: View {
	var body: some View {
		TabView {
			PhotoCategoryView()
				.tabItem {
					Label("Categories", systemImage: "tag.fill")
				}
			TipView()
				.tabItem {
					Label("Tips", systemImage: "wand.and.sparkles")
				}
			//            FavoritesView()
			//                .tabItem {
			//                    Label("Favorites", systemImage: "heart")
			//                }
			//			CameraListView()
			//				.tabItem {
			//					Label("My Camera", systemImage: "camera")
			//				}
			//
			
		}
	}
}

#Preview {
	ContentView()
}
