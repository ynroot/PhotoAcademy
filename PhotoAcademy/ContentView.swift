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
            TaskView()
                .tabItem{
                    Label("Tasks", systemImage: "pencil.and.list.clipboard")
                }
		}
	}
    
    
}

#Preview {
	ContentView()
}
