import SwiftUI
import SwiftData

struct TipDetailView: View {
	let tip: Tip
	@Environment(\.colorScheme) var colorScheme
    @Environment(\.modelContext) private var modelContext
    
    @State private var showToast = false
    @State private var toastMessage = ""


	
	var body: some View {
		ScrollView {
			LazyVStack(alignment: .leading, spacing: 24) {
				// Hero Header Section
				HeroHeaderSection(tip: tip)
				
				// Key Points Card
				KeyPointsCard(keyPoints: tip.keyPoints)
				
				// Description Section
				DescriptionTipSection(description: tip.descriptionText)
				
				// Quick Action Footer
				QuickActionFooter()
			}
			.padding(20)
			.padding(.bottom, 32)
		}
		.background(
			LinearGradient(
				colors: [
					Color(.systemBackground),
					Color(.systemGray6).opacity(0.5)
				],
				startPoint: .topLeading,
				endPoint: .bottomTrailing
			)
			.ignoresSafeArea()
		)
        //.navigationBarTitleDisplayMode(.inline)
        //.navigationBarHidden(true)
		//.navigationTitle(tip.title)
		.navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    HapticManager.soft()
                    addTaskFromTip()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.blue)
                }
            }
        }
        .overlay(alignment: .bottom) {
            if showToast {
                ToastView(message: toastMessage)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .padding(.bottom, 20)
            }
        }


	}
    
    
    private func addTaskFromTip() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        let newTask = TaskModel(title: tip.title, iconName: "wand.and.sparkles")
        modelContext.insert(newTask)
        showToastMessage("Task added")
    }
    
    private func showToastMessage(_ message: String) {
        toastMessage = message

        withAnimation {
            showToast = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                showToast = false
            }
        }
    }
    
}

// MARK: - Hero Header Section
struct HeroHeaderSection: View {
	let tip: Tip
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			// Main gradient background with icon
			ZStack {
				RoundedRectangle(cornerRadius: 28)
					.fill(
						LinearGradient(
							colors: [.blue.opacity(0.1), .orange.opacity(0.1)],
							startPoint: .topLeading,
							endPoint: .bottomTrailing
						)
					)
					.frame(height: 120)
				
				HStack {
					Image(systemName: "lightbulb.fill")
						.font(.system(size: 56))
						.foregroundStyle(
							.linearGradient(
								colors: [.orange, .yellow],
								startPoint: .topLeading,
								endPoint: .bottomTrailing
							)
						)
					
					VStack(alignment: .leading, spacing: 4) {
						Text("Photography Pro Tip")
							.font(.subheadline.weight(.medium))
							.foregroundStyle(.secondary)
							.textCase(.uppercase)
							.tracking(1)
						
						Text(tip.title)
							.font(.title.weight(.bold))
							.foregroundStyle(.primary)
							.lineLimit(2)
					}
					.padding(.trailing, 8)
					
					Spacer()
				}
				.padding(24)
			}
			.overlay(
				RoundedRectangle(cornerRadius: 28)
					.stroke(
						LinearGradient(
							colors: [.white.opacity(0.3), .clear],
							startPoint: .topLeading,
							endPoint: .bottomTrailing
						),
						lineWidth: 1
					)
			)
			.shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
		}
	}
}

// MARK: - Key Points Card
struct KeyPointsCard: View {
	let keyPoints: [String]
	
	var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			HStack {
				Image(systemName: "list.bullet.rectangle.fill")
					.font(.title2)
					.foregroundStyle(.blue)
				Text("Key Points")
					.font(.title2.weight(.semibold))
				Spacer()
			}
			
			LazyVStack(spacing: 12) {
				ForEach(Array(keyPoints.enumerated()), id: \.offset) { index, point in
					KeyPointItem(point: point, index: index)
				}
			}
		}
		.padding(24)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 20))
		.shadow(color: .black.opacity(0.05), radius: 15, x: 0, y: 5)
	}
}

// MARK: - Key Point Item
struct KeyPointItem: View {
	let point: String
	let index: Int
	
	var body: some View {
		HStack(spacing: 16) {
			ZStack {
				Circle()
					.fill(.blue.opacity(0.1))
					.frame(width: 32, height: 32)
				Text("\(index + 1)")
					.font(.headline.bold())
					.foregroundStyle(.blue)
					.frame(width: 32, height: 32)
			}
			
			Text(point)
				.font(.body)
				.foregroundStyle(.primary)
				.multilineTextAlignment(.leading)
			
			Spacer()
		}
	}
}

// MARK: - Description Section
struct DescriptionTipSection: View {
	let description: String
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			Label("Detailed Explanation", systemImage: "doc.text.fill")
				.font(.title2.weight(.semibold))
				.foregroundStyle(.indigo)
			
			Text(description)
				.font(.body)
				.foregroundStyle(.primary)
				.multilineTextAlignment(.leading)
				.lineSpacing(6)
				.frame(maxWidth: .infinity, alignment: .leading)
		}
	}
}

// MARK: - Quick Action Footer
struct QuickActionFooter: View {
	
	@State private var isSharePresented = false
	var body: some View {
		VStack(spacing: 16) {
//			QuickActionButton(
//				icon: "camera.fill",
//				label: "Practice Now",
//				color: .blue,
//				action: {
//					print("clicked =)")
//				}
//			)
			
			QuickActionButton(
				icon: "square.and.arrow.up",
				label: "Share Tip",
				color: .green
			) {
				isSharePresented = true
			}
			.sheet(isPresented: $isSharePresented) {
				ShareView(items: ["Check out this tip!"])
			}


		}
		.padding(20)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 20))
		.shadow(color: .black.opacity(0.05), radius: 15, x: 0, y: 5)
	}
}

// MARK: - Quick Action Button
struct QuickActionButton: View {
	let icon: String
	let label: String
	let color: Color
	let action: () -> Void   // ← Add this
	
	var body: some View {
		Button(action: action) {   // ← Use it here
			HStack(spacing: 12) {
				Image(systemName: icon)
					.font(.title3)
					.foregroundStyle(color)
				
				Text(label)
					.font(.headline.weight(.medium))
					.foregroundStyle(.primary)
				
				Spacer()
				
				Image(systemName: "chevron.right")
					.font(.caption)
					.foregroundStyle(.secondary)
			}
			.padding(.vertical, 16)
			.padding(.horizontal, 20)
		}
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 12))
	}
}


struct ShareView: UIViewControllerRepresentable {
	let items: [Any]
	
	func makeUIViewController(context: Context) -> UIActivityViewController {
		UIActivityViewController(activityItems: items, applicationActivities: nil)
	}
	
	func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
	NavigationStack {
		TipDetailView(
			tip: Tip(
				id: 1,
				title: "Work with Your Composition",
				keyPoints: [
					"Avoid autopilot; put thought into every shot.",
					"Don't cut off important parts of the subject.",
					"Keep horizons level and eliminate distractions.",
					"Experiment with alternative compositions if the first doesn't work."
				],
				descriptionText: "To take engaging photos, you need to be engaged with what you're doing. Don't just fly by on autopilot. Instead, put thought into your composition and try to make your photos as good as possible. That starts with knowing the basics of how to compose good photos. Don't cut off important parts of your subject with the edge of your frame. Keep your horizons level, and try to eliminate any distractions in your photo by adjusting your composition. See if your photo has a sense of balance and simplicity. If the photo doesn't look good on your first try, keep experimenting until you get it right."
			)
		)
	}
}
