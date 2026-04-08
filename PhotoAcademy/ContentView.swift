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
			CameraTypeView()
				.tabItem {
					Label("Cam Type", systemImage: "camera")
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
