import SwiftUI

struct TipView: View {
	@State private var tips: [TipModel] = []
	
	var body: some View {
		NavigationStack {
			List {
				ForEach(Array(tips.enumerated()), id: \.offset) { index, tip in
					NavigationLink {
						TipDetailView(tip: tip)
					} label: {
						KeyPointItem(point: tip.title, index: index + 0)
					}
				}
			}
			.navigationTitle("Photography Tips")
			.onAppear {
				loadTips()
			}
		}
	}
	
	private func loadTips() {
		guard let url = Bundle.main.url(forResource: "tip_examples", withExtension: "json") else {
			print("❌ tip_examples.json not found in bundle")
			return
		}
		
		do {
			let data = try Data(contentsOf: url)
			tips = try JSONDecoder().decode([TipModel].self, from: data)
		} catch {
			print("❌ Failed to decode tip_examples.json:", error)
		}
	}
}

#Preview {
	TipView()
}
