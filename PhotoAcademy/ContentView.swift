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
    @State private var selectedTab = 0

    private static let tabs: [MainTab] = [
        MainTab(title: "Explore", systemImage: "tag.fill", content: AnyView(PhotoCategoryView())),
        MainTab(title: "Learn", systemImage: "wand.and.sparkles", content: AnyView(TipView())),
        MainTab(title: "Gear", systemImage: "camera", content: AnyView(CameraView())),
        MainTab(title: "Tasks", systemImage: "pencil.and.list.clipboard", content: AnyView(TaskView()))
    ]

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(Array(Self.tabs.enumerated()), id: \.offset) { index, tab in
                tab.content
                    .tabItem {
                        Label(tab.title, systemImage: tab.systemImage)
                    }
                    .tag(index)   // ← IMPORTANT
            }
        }
        .onChange(of: selectedTab) { oldValue, newValue in
            HapticManager.soft()
        }

    }
}


#Preview("Main ContentView Preview") {
    ContentView()
}
