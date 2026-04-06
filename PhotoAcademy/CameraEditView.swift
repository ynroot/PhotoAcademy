import SwiftUI
import SwiftData
import PhotosUI

struct EditCameraView: View {
	@Bindable var camera: CameraModel
	@Environment(\.dismiss) private var dismiss
	
	@State private var selectedImage: PhotosPickerItem?
	
	var body: some View {
		NavigationStack {
			Form {
				
				// MARK: - Image Picker
				Section("Camera Image") {
					PhotosPicker("Select Image", selection: $selectedImage, matching: .images)
					
					if let data = camera.imageData,
					   let uiImage = UIImage(data: data) {
						Image(uiImage: uiImage)
							.resizable()
							.scaledToFit()
							.frame(height: 200)
							.cornerRadius(12)
					}
				}
				.onChange(of: selectedImage, initial: false) { oldValue, newValue in
					Task {
						if let data = try? await newValue?.loadTransferable(type: Data.self) {
							camera.imageData = data
						}
					}
				}



				
				// MARK: - Basic Info
				Section("Basic Info") {
					TextField("Name", text: $camera.name)
				}
				
				// MARK: - Specs
				Section("Specifications") {
					TextField("Sensor", text: $camera.sensor)
					TextField("Megapixels", text: $camera.megapixels)
					TextField("Mount", text: $camera.mount)
					TextField("ISO Range", text: $camera.isoRange)
					TextField("Shutter Speed", text: $camera.shutterSpeedRange)
					TextField("Video Specs", text: $camera.videoSpecs)
					TextField("Weight", text: $camera.weight)
				}
				
				// MARK: - description_note
				Section("description_note") {
					TextField("description_note", text: $camera.description_note, axis: .vertical)
						.lineLimit(4...10)
				}
			}
			.navigationTitle("Edit Camera")
			.toolbar {
				Button("Done") { dismiss() }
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
