//
//  EditCameraView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

//
//  EditCameraView.swift
//  PhotoAcademy
//

import SwiftUI
import SwiftData

struct EditCameraView: View {
	@Bindable var camera: CameraModel
	@Environment(\.dismiss) private var dismiss
	
	var body: some View {
		NavigationStack {
			Form {
				Section("Basic Info") {
					TextField("Name", text: $camera.name)
					TextField("Image Name", text: $camera.imageName)
				}
				
				Section("Specs") {
					TextField("Sensor", text: $camera.sensor)
					TextField("Megapixels", text: $camera.megapixels)
					TextField("Mount", text: $camera.mount)
					TextField("ISO Range", text: $camera.isoRange)
					TextField("Shutter Speed", text: $camera.shutterSpeedRange)
					TextField("Video Specs", text: $camera.videoSpecs)
					TextField("Weight", text: $camera.weight)
				}
				
				Section("Description") {
					TextField("Description", text: $camera.description_note, axis: .vertical)
						.lineLimit(4...10)
				}
			}
			.navigationTitle("Edit Camera")
			.toolbar {
				ToolbarItem(placement: .topBarTrailing) {
					Button("Done") { dismiss() }
				}
			}
		}
	}
}

#Preview {
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container = try! ModelContainer(for: CameraModel.self, configurations: config)
	let context = container.mainContext
	
	let sample = CameraModel.example
	context.insert(sample)
	
	return EditCameraView(camera: sample)
		.modelContainer(container)
}
