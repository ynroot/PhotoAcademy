import SwiftUI

struct TipView: View {
    @State private var tips: [Tip] = []

    var body: some View {
        NavigationStack {
            List {
                ForEach(Array(tips.enumerated()), id: \.offset) { index, tip in
                    NavigationLink {
                        TipDetailView(tip: tip)
                    } label: {
                        KeyPointItem(point: tip.title, index: index)
                            .contentShape(Rectangle())          // full row tappable
                            .simultaneousGesture(
                                TapGesture().onEnded {
//                                    HapticManager.soft()
                                    print("tap")
                                    print("row tapped:", index)
                                }
                            )
                    }
                    .buttonStyle(.plain)                        // keep it simple
                }
            }
            .navigationTitle("Tips")
            .onAppear {
                tips = TipLoader.loadTips()
            }
        }
    }
}


#Preview {
	TipView()
}
