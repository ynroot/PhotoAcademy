//
//import SwiftUI
//
//struct PhotoDetailView: View {
//	let photo: PhotoExample
//	@State private var imageScale: CGFloat = 1.0
//	@Environment(\.colorScheme) var colorScheme
//	
//	var body: some View {
//		ScrollView {
//			LazyVStack(alignment: .leading, spacing: 24) {
//				// Hero Image Section
//				HeroImageSection(photo: photo, imageScale: $imageScale)
//				
//				// Camera Settings Card
//				CameraSettingsCard(photo: photo)
//				
//				// Description Section
//				DescriptionSection(photo: photo)
//				
//				// Tips Section
//				TipsSection(tips: photo.tips)
//				
//				// Photo Metadata Footer
//				MetadataFooter(photo: photo)
//			}
//			.padding(20)
//			.padding(.bottom, 32)
//		}
//		.background(
//			LinearGradient(
//				colors: [
//					Color(.systemBackground),
//					Color(.systemGray6).opacity(0.5)
//				],
//				startPoint: .topLeading,
//				endPoint: .bottomTrailing
//			)
//			.ignoresSafeArea()
//		)
//		.navigationTitle(photo.title)
//		.navigationBarTitleDisplayMode(.large)
//		.toolbar {
//			ToolbarItem(placement: .topBarTrailing) {
//				Button(action: {}) {
//					Image(systemName: "ellipsis.circle.fill")
//						.font(.title3)
//						.foregroundStyle(.secondary)
//				}
//			}
//		}
//	}
//}
//
//// MARK: - Hero Image Section
//struct HeroImageSection: View {
//	let photo: PhotoExample
//	@Binding var imageScale: CGFloat
//	
//	var body: some View {
//		VStack(alignment: .leading, spacing: 16) {
//			Image(photo.imageName)
//				.resizable()
//				.scaledToFill()
//				.frame(maxHeight: 400)
//				.clipped()
//				.cornerRadius(24)
//				.overlay(
//					RoundedRectangle(cornerRadius: 24)
//						.stroke(
//							LinearGradient(
//								colors: [.white.opacity(0.3), .clear],
//								startPoint: .topLeading,
//								endPoint: .bottomTrailing
//							),
//							lineWidth: 1
//						)
//				)
//				.shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
//				.overlay(
//					VStack {
//						Spacer()
//						HStack {
//							Spacer()
//							Image(systemName: "arrow.up.left.and.arrow.down.right")
//								.font(.title2)
//								.foregroundStyle(.white.opacity(0.8))
//								.padding(16)
//								.background(.ultraThinMaterial, in: Circle())
//								.shadow(radius: 5)
//						}
//					},
//					alignment: .bottomTrailing
//				)
//				.scaleEffect(imageScale)
//				.gesture(
//					MagnificationGesture()
//						.onChanged { value in
//							imageScale = value
//						}
//						.onEnded { _ in
//							withAnimation(.spring()) {
//								imageScale = 1.0
//							}
//						}
//				)
//			
//			Text(photo.title)
//				.font(.largeTitle.weight(.bold))
//				.foregroundStyle(.primary)
//		}
//	}
//}
//
//// MARK: - Camera Settings Card
//struct CameraSettingsCard: View {
//	let photo: PhotoExample
//	
//	var body: some View {
//		VStack(alignment: .leading, spacing: 20) {
//			HStack {
//				Image(systemName: "camera.fill")
//					.font(.title2)
//					.foregroundStyle(.blue)
//				Text("Camera Settings")
//					.font(.title2.weight(.semibold))
//				Spacer()
//			}
//			
//			HStack(spacing: 24) {
//				CameraSettingItem(
//					icon: "camera.aperture",
//					label: "Aperture",
//					value: photo.aperture
//				)
//				CameraSettingItem(
//					icon: "timer",
//					label: "Shutter",
//					value: photo.shutterSpeed
//				)
//				CameraSettingItem(
//					icon: "sun.max.fill",
//					label: "ISO",
//					value: photo.iso
//				)
//				CameraSettingItem(
//					icon: "ruler",
//					label: "Focal",
//					value: photo.focalLength
//				)
//			}
//		}
//		.padding(24)
//		.background(.ultraThinMaterial)
//		.clipShape(RoundedRectangle(cornerRadius: 20))
//		.shadow(color: .black.opacity(0.05), radius: 15, x: 0, y: 5)
//	}
//}
//
//// MARK: - Camera Setting Item
//struct CameraSettingItem: View {
//	let icon: String
//	let label: String
//	let value: String
//	
//	var body: some View {
//		VStack(spacing: 8) {
//			Image(systemName: icon)
//				.font(.title3)
//				.foregroundStyle(.secondary)
//			
//			Text(value)
//				.font(.headline.weight(.medium))
//				.foregroundStyle(.primary)
//			
//			Text(label)
//				.font(.caption)
//				.foregroundStyle(.secondary)
//				.textCase(.uppercase)
//				.tracking(1)
//		}
//	}
//}
//
//// MARK: - Description Section
//struct DescriptionSection: View {
//	let photo: PhotoExample
//	
//	var body: some View {
//		VStack(alignment: .leading, spacing: 16) {
//			Label("Description", systemImage: "text.alignleft")
//				.font(.title2.weight(.semibold))
//			
//			Text(photo.description)
//				.font(.body)
//				.foregroundStyle(.primary)
//				.multilineTextAlignment(.leading)
//				.lineSpacing(4)
//		}
//	}
//}
//
//// MARK: - Tips Section
//struct TipsSection: View {
//	let tips: [String]
//	
//	var body: some View {
//		VStack(alignment: .leading, spacing: 16) {
//			Label("Pro Tips", systemImage: "lightbulb.fill")
//				.font(.title2.weight(.semibold))
//				.foregroundStyle(.orange)
//			
//			ForEach(tips, id: \.self) { tip in
//				TipCard(tip: tip)
//			}
//		}
//	}
//}
//
//// MARK: - Tip Card
//struct TipCard: View {
//	let tip: String
//	
//	var body: some View {
//		HStack(spacing: 16) {
//			Image(systemName: "lightbulb.fill")
//				.font(.title2)
//				.foregroundStyle(.orange)
//				.frame(width: 44, height: 44)
//				.background(.orange.opacity(0.1))
//				.clipShape(Circle())
//			
//			Text(tip)
//				.font(.body)
//				.foregroundStyle(.primary)
//			
//			Spacer()
//		}
//		.padding(20)
//		.background(.ultraThinMaterial)
//		.clipShape(RoundedRectangle(cornerRadius: 16))
//	}
//}
//
//// MARK: - Metadata Footer
//struct MetadataFooter: View {
//	let photo: PhotoExample
//	
//	var body: some View {
//		HStack(spacing: 20) {
//			VStack(alignment: .leading, spacing: 4) {
//				Text("Difficulty")
//					.font(.caption)
//					.foregroundStyle(.secondary)
//				Text(photo.difficulty)
//					.font(.headline.weight(.medium))
//					.foregroundStyle(.primary)
//			}
//			
//			Divider()
//				.frame(height: 30)
//			
//			VStack(alignment: .leading, spacing: 4) {
//				Text("Category")
//					.font(.caption)
//					.foregroundStyle(.secondary)
//				HStack {
//					Image(photo.categoryImage)
//						.resizable()
//						.frame(width: 24, height: 24)
//						.cornerRadius(6)
//					Text(photo.category)
//						.font(.headline.weight(.medium))
//						.foregroundStyle(.primary)
//				}
//			}
//			
//			Spacer()
//		}
//		.padding(20)
//		.background(.ultraThinMaterial)
//		.clipShape(RoundedRectangle(cornerRadius: 16))
//		.shadow(color: .black.opacity(0.05), radius: 10)
//	}
//}
//
//#Preview {
//	NavigationStack {
//		PhotoDetailView(photo: PhotoExample(
//			id: UUID(),
//			title: "Golden Hour Portrait",
//			imageName: "portrait_window_light",
//			aperture: "f/2.8",
//			shutterSpeed: "1/160s",
//			iso: "400",
//			focalLength: "50mm",
//			camera: "Canon EOS R",
//			lens: "RF 50mm f/1.8",
//			description: "This portrait was captured during the golden hour, utilizing the soft natural light filtering through the window. The shallow depth of field created by f/2.8 aperture beautifully isolates the subject from the background.",
//			tips: [
//				"Shoot during golden hour for soft, flattering light",
//				"Use wide apertures (f/2.8 or lower) for creamy bokeh",
//				"Position subject near natural light sources"
//			],
//			difficulty: "Intermediate",
//			category: "Portrait",
//			categoryImage: "category_Portrait"
//		))
//	}
//}


import SwiftUI

struct PhotoDetailView: View {
	let photo: PhotoExample
	@State private var imageScale: CGFloat = 1.0
	// NEW: State to control modal presentation
	@State private var isImageExpanded = false
	@Environment(\.colorScheme) var colorScheme
	
	var body: some View {
		ScrollView {
			LazyVStack(alignment: .leading, spacing: 24) {
				// Hero Image Section - Updated with callback
				HeroImageSection(
					photo: photo,
					imageScale: $imageScale,
					// NEW: Action triggered when expand icon is tapped
					onExpand: {
						isImageExpanded = true
					}
				)
				
				// Camera Settings Card
				CameraSettingsCard(photo: photo)
				
				// Description Section
				DescriptionSection(photo: photo)
				
				// Tips Section
				TipsSection(tips: photo.tips)
				
				// Photo Metadata Footer
				MetadataFooter(photo: photo)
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
		// NEW: Full-screen modal presentation
		.fullScreenCover(isPresented: $isImageExpanded) {
			FullScreenImageModal(imageName: photo.imageName, isPresented: $isImageExpanded)
		}
		.navigationTitle(photo.title)
		.navigationBarTitleDisplayMode(.large)
		.toolbar {
			ToolbarItem(placement: .topBarTrailing) {
				Button(action: {}) {
					Image(systemName: "ellipsis.circle.fill")
						.font(.title3)
						.foregroundStyle(.secondary)
				}
			}
		}
	}
}

// MARK: - Hero Image Section
struct HeroImageSection: View {
	let photo: PhotoExample
	@Binding var imageScale: CGFloat
	// NEW: Closure to handle the expansion request
	let onExpand: () -> Void
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			Image(photo.imageName)
				.resizable()
				.scaledToFill()
				.frame(maxHeight: 400)
				.clipped()
				.cornerRadius(24)
				.overlay(
					RoundedRectangle(cornerRadius: 24)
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
				.overlay(
					VStack {
						Spacer()
						HStack {
							Spacer()
							// UPDATED: Standardized Button placement and logic
							Button(action: onExpand) {
								Image(systemName: "arrow.up.left.and.arrow.down.right")
									.font(.title2)
									.foregroundStyle(.white.opacity(0.8))
									.padding(16)
									.background(.ultraThinMaterial, in: Circle())
									.shadow(radius: 5)
							}
						}
					},
					alignment: .bottomTrailing
				)
				.scaleEffect(imageScale)
				.gesture(
					MagnificationGesture()
						.onChanged { value in
							imageScale = value
						}
						.onEnded { _ in
							withAnimation(.spring()) {
								imageScale = 1.0
							}
						}
				)
			
			Text(photo.title)
				.font(.largeTitle.weight(.bold))
				.foregroundStyle(.primary)
		}
	}
}

// MARK: - New Full Screen Image Modal
struct FullScreenImageModal: View {
	let imageName: String
	@Binding var isPresented: Bool
	@State private var zoomScale: CGFloat = 1.0
	@State private var lastZoomScale: CGFloat = 1.0
	@State private var offset: CGSize = .zero
	@State private var lastOffset: CGSize = .zero
	
	var body: some View {
		NavigationStack {
			ZStack {
				// Dark immersive background
				Color.black.ignoresSafeArea()
				
				// Interactive Image View
				Image(imageName)
					.resizable()
					.scaledToFit()
				// Apply zoom and panning modifiers
					.offset(offset)
					.scaleEffect(zoomScale)
					.gesture(
						// Combined gesture: Pinch to Zoom and Drag to Pan
						SimultaneousGesture(
							MagnificationGesture()
								.onChanged { value in
									// Smooth zooming logic
									let delta = value / lastZoomScale
									lastZoomScale = value
									let newScale = zoomScale * delta
									// Limit zoom between 1x and 4x
									zoomScale = min(max(newScale, 1.0), 4.0)
								}
								.onEnded { _ in
									// Reset intermediate scale state
									lastZoomScale = 1.0
									// Snap back if zoomed out too far (rubber-banding effect)
									if zoomScale < 1.0 {
										withAnimation(.spring()) {
											zoomScale = 1.0
										}
									}
								},
							DragGesture()
								.onChanged { value in
									// Only pan if zoomed in
									if zoomScale > 1.0 {
										offset = CGSize(
											width: lastOffset.width + value.translation.width,
											height: lastOffset.height + value.translation.height
										)
									}
								}
								.onEnded { _ in
									// Reset or update offset state
									if zoomScale > 1.0 {
										lastOffset = offset
									} else {
										// Reset translation if fully zoomed out
										withAnimation(.spring()) {
											offset = .zero
											lastOffset = .zero
										}
									}
								}
						)
					)
				// Double tap to quickly zoom in/out
					.onTapGesture(count: 2) {
						withAnimation(.spring()) {
							if zoomScale > 1.0 {
								zoomScale = 1.0
								offset = .zero
								lastOffset = .zero
							} else {
								zoomScale = 2.0
							}
						}
					}
			}
			.toolbar {
				// Dismiss button in the top bar
				ToolbarItem(placement: .topBarTrailing) {
					Button(action: {
						isPresented = false
					}) {
						Image(systemName: "xmark.circle.fill")
							.font(.title2)
							.foregroundStyle(.white.opacity(0.8))
					}
				}
			}
		}
	}
}

// MARK: - Rest of the existing views (unchanged)
struct CameraSettingsCard: View {
	let photo: PhotoExample
	
	var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			HStack {
				Image(systemName: "camera.fill")
					.font(.title2)
					.foregroundStyle(.blue)
				Text("Camera Settings")
					.font(.title2.weight(.semibold))
				Spacer()
			}
			
			HStack(spacing: 24) {
				CameraSettingItem(
					icon: "camera.aperture",
					label: "Aperture",
					value: photo.aperture
				)
				CameraSettingItem(
					icon: "timer",
					label: "Shutter",
					value: photo.shutterSpeed
				)
				CameraSettingItem(
					icon: "sun.max.fill",
					label: "ISO",
					value: photo.iso
				)
				CameraSettingItem(
					icon: "ruler",
					label: "Focal",
					value: photo.focalLength
				)
			}
		}
		.padding(24)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 20))
		.shadow(color: .black.opacity(0.05), radius: 15, x: 0, y: 5)
	}
}

struct CameraSettingItem: View {
	let icon: String
	let label: String
	let value: String
	
	var body: some View {
		VStack(spacing: 8) {
			Image(systemName: icon)
				.font(.title3)
				.foregroundStyle(.secondary)
			
			Text(value)
				.font(.headline.weight(.medium))
				.foregroundStyle(.primary)
			
			Text(label)
				.font(.caption)
				.foregroundStyle(.secondary)
				.textCase(.uppercase)
				.tracking(1)
		}
	}
}

struct DescriptionSection: View {
	let photo: PhotoExample
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			Label("Description", systemImage: "text.alignleft")
				.font(.title2.weight(.semibold))
			
			Text(photo.description)
				.font(.body)
				.foregroundStyle(.primary)
				.multilineTextAlignment(.leading)
				.lineSpacing(4)
		}
	}
}

struct TipsSection: View {
	let tips: [String]
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			Label("Pro Tips", systemImage: "lightbulb.fill")
				.font(.title2.weight(.semibold))
				.foregroundStyle(.orange)
			
			ForEach(tips, id: \.self) { tip in
				TipCard(tip: tip)
			}
		}
	}
}

struct TipCard: View {
	let tip: String
	
	var body: some View {
		HStack(spacing: 16) {
			Image(systemName: "lightbulb.fill")
				.font(.title2)
				.foregroundStyle(.orange)
				.frame(width: 44, height: 44)
				.background(.orange.opacity(0.1))
				.clipShape(Circle())
			
			Text(tip)
				.font(.body)
				.foregroundStyle(.primary)
			
			Spacer()
		}
		.padding(20)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 16))
	}
}

struct MetadataFooter: View {
	let photo: PhotoExample
	
	var body: some View {
		HStack(spacing: 20) {
			VStack(alignment: .leading, spacing: 4) {
				Text("Difficulty")
					.font(.caption)
					.foregroundStyle(.secondary)
				Text(photo.difficulty)
					.font(.headline.weight(.medium))
					.foregroundStyle(.primary)
			}
			
			Divider()
				.frame(height: 30)
			
			VStack(alignment: .leading, spacing: 4) {
				Text("Category")
					.font(.caption)
					.foregroundStyle(.secondary)
				HStack {
					Image(photo.categoryImage)
						.resizable()
						.frame(width: 24, height: 24)
						.cornerRadius(6)
					Text(photo.category)
						.font(.headline.weight(.medium))
						.foregroundStyle(.primary)
				}
			}
			
			Spacer()
		}
		.padding(20)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 16))
		.shadow(color: .black.opacity(0.05), radius: 10)
	}
}

// Ensure the PhotoExample definition is available (or replace it with your actual model)
// struct PhotoExample: Identifiable { ... }

#Preview {
	NavigationStack {
		PhotoDetailView(photo: PhotoExample(
			id: UUID(),
			title: "Golden Hour Portrait",
			imageName: "portrait_window_light",
			aperture: "f/2.8",
			shutterSpeed: "1/160s",
			iso: "400",
			focalLength: "50mm",
			camera: "Canon EOS R",
			lens: "RF 50mm f/1.8",
			description: "This portrait was captured during the golden hour, utilizing the soft natural light filtering through the window. The shallow depth of field created by f/2.8 aperture beautifully isolates the subject from the background.",
			tips: [
				"Shoot during golden hour for soft, flattering light",
				"Use wide apertures (f/2.8 or lower) for creamy bokeh",
				"Position subject near natural light sources"
			],
			difficulty: "Intermediate",
			category: "Portrait",
			categoryImage: "category_Portrait"
		))
	}
}
