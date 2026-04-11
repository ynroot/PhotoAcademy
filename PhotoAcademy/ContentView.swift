import SwiftUI

struct ContentView: View {
	var body: some View {
		TabView {
			PhotoCategoryView()
				.tabItem {
					Label("Explore", systemImage: "tag.fill")
				}
			TipView()
				.tabItem {
					Label("Learn", systemImage: "wand.and.sparkles")
				}
			CameraView()
				.tabItem {
					Label("Gear", systemImage: "camera")
				}
			            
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
