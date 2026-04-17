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
						KeyPointItem(point: tip.title, index: index + 0)
                            .onTapGesture {
                                HapticManager.soft()
                            }
					}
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
