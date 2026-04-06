import SwiftUI

struct TipDetailView: View {
	let tip: TipModel
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 24) {
				
				// Title
				Text(tip.title)
					.font(.largeTitle.bold())
				
				// Key Points
				VStack(alignment: .leading, spacing: 8) {
					ForEach(tip.key_points, id: \.self) { point in
						HStack(alignment: .top) {
							Image(systemName: "checkmark.circle.fill")
								.foregroundColor(.green)
							Text(point)
						}
					}
				}
				
				// Description
				Text(tip.description)
					.font(.body)
					.foregroundColor(.secondary)
				
				Spacer()
			}
			.padding()
		}
		.navigationTitle(tip.title)
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
	TipDetailView(
		tip: TipModel(
			id: 1,
			title: "Example Tip",
			key_points: ["Point A", "Point B"],
			description: "Example description."
		)
	)
}
