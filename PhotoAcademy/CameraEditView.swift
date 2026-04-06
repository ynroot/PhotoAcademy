import SwiftUI
import SwiftData
import PhotosUI

struct CameraEditView: View {
	@Environment(\.dismiss) private var dismiss
	@Environment(\.modelContext) private var context
	
	@Bindable var camera: CameraModel
	let mode: CameraEditMode
	
	@State private var selectedImage: PhotosPickerItem?
	
	// Toast
	@State private var showToast = false
	@State private var toastMessage = ""
	@State private var toastColor: Color = .green
	@State private var toastIcon = "checkmark.circle"
	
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
				.onChange(of: selectedImage) { _, newValue in
					Task {
						if let data = try? await newValue?.loadTransferable(type: Data.self) {
							camera.imageData = data
						}
					}
				}
				
				// MARK: - Basic Info
				Section("Basic Info") {
					TextField("Camera Name", text: $camera.name)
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
				
				// MARK: - Notes
				Section("Notes") {
					TextField("Description / Notes", text: $camera.description_note, axis: .vertical)
						.lineLimit(4...10)
				}
			}
			.navigationTitle(mode == .add ? "Add Camera" : "Edit Camera")
			.toolbar {
				ToolbarItem(placement: .topBarLeading) {
					Button("Cancel") { dismiss() }
				}
				
				ToolbarItem(placement: .topBarTrailing) {
					Button(mode == .add ? "Add" : "Save") {
						saveCamera()
					}
				}
			}
		}
		.toast(isPresented: $showToast, message: toastMessage, systemImage: toastIcon, color: toastColor)
	}
	
	// MARK: - Save Logic
	private func saveCamera() {
		do {
			try context.save()
			
			if mode == .add {
				showFeedback("Camera added", icon: "plus.circle", color: .blue)
			} else {
				showFeedback("Camera updated", icon: "checkmark.circle", color: .green)
			}
			
			dismiss()
			
		} catch {
			showFeedback("Save failed", icon: "xmark.octagon", color: .red)
		}
	}
	
	private func showFeedback(_ message: String, icon: String, color: Color) {
		toastMessage = message
		toastIcon = icon
		toastColor = color
		withAnimation { showToast = true }
	}
}
