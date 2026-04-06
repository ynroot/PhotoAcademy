//
//  CameraDetailsView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

//
//  CameraView.swift
//  PhotoAcademy
//

import SwiftUI
import SwiftData

struct CameraView: View {
	@Environment(\.modelContext) private var context
	@State private var isEditing = false
	
	let camera: CameraModel
	
	var body: some View {
		NavigationStack {
			ScrollView {
				VStack(alignment: .leading, spacing: 20) {
					
					Image(camera.imageName)
						.resizable()
						.scaledToFit()
						.frame(maxWidth: .infinity)
						.cornerRadius(16)
						.shadow(radius: 6)
					
					Text(camera.name)
						.font(.largeTitle.bold())
						.padding(.top, 8)
					
					VStack(alignment: .leading, spacing: 12) {
						Text("Specifications")
							.font(.title2.bold())
						
						specRow(label: "Sensor", value: camera.sensor)
						specRow(label: "Megapixels", value: camera.megapixels)
						specRow(label: "Mount", value: camera.mount)
						specRow(label: "ISO Range", value: camera.isoRange)
						specRow(label: "Shutter Speed", value: camera.shutterSpeedRange)
						specRow(label: "Video", value: camera.videoSpecs)
						specRow(label: "Weight", value: camera.weight)
						
						Text("Note")
							.font(.title2.bold())
						Text(camera.description_note)
							.font(.body)
							.foregroundColor(.secondary)
						
					}
					.padding()
					.background(.ultraThinMaterial)
					.cornerRadius(16)
					
//					VStack(alignment: .leading, spacing: 12) {
//						Text("About This Camera")
//							.font(.title2.bold())
//						
//						Text(camera.description_note)
//							.font(.body)
//							.foregroundColor(.secondary)
//					}
//					.padding(.bottom, 40)
				}
				.padding()
			}
			.navigationTitle("Camera Details")
			.toolbar {
				Button("Edit") {
					isEditing = true
				}
			}
			.sheet(isPresented: $isEditing) {
				EditCameraView(camera: camera)
			}
		}
	}
	
	@ViewBuilder
	private func specRow(label: String, value: String) -> some View {
		HStack {
			Text(label)
				.font(.headline)
			Spacer()
			Text(value)
				.foregroundColor(.secondary)
		}
		.padding(.vertical, 4)
	}
}

#Preview {
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container = try! ModelContainer(for: CameraModel.self, configurations: config)
	let context = container.mainContext
	
	let sample = CameraModel.example
	context.insert(sample)
	
	return CameraView(camera: sample)
		.modelContainer(container)
}
