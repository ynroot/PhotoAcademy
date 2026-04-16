import SwiftUI

/// Represents a single tab in the main ContentView's TabView.
private struct MainTab: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let systemImage: String
    let content: AnyView
    
    static func == (lhs: MainTab, rhs: MainTab) -> Bool {
        lhs.id == rhs.id
    }
}

struct ContentView: View {
    // Using a static constant improves performance—these views aren't recreated every render.
    private static let tabs: [MainTab] = [
        MainTab(title: "Explore", systemImage: "tag.fill", content: AnyView(PhotoCategoryView())),
        MainTab(title: "Learn", systemImage: "wand.and.sparkles", content: AnyView(TipView())),
        MainTab(title: "Gear", systemImage: "camera", content: AnyView(CameraView())),
        MainTab(title: "Tasks", systemImage: "pencil.and.list.clipboard", content: AnyView(TaskView()))
    ]
    
    var body: some View {
        TabView {
            ForEach(Self.tabs) { tab in
                tab.content
                    .tabItem {
                        Label(tab.title, systemImage: tab.systemImage)
                    }
            }
        }
    }
}

#Preview("Main ContentView Preview") {
    ContentView()
}
