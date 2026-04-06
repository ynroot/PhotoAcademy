import SwiftUI
import SwiftData

struct CameraView: View {
	@Environment(\.modelContext) private var context
	
	@State private var isEditing = false
	@State private var newCamera: CameraModel?
	
	// Toast
	@State private var showToast = false
	@State private var toastMessage = ""
	@State private var toastColor: Color = .green
	@State private var toastIcon = "checkmark.circle"
	
	let camera: CameraModel
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 20) {
				
				// MARK: - Camera Image
				if let data = camera.imageData,
				   let uiImage = UIImage(data: data) {
					Image(uiImage: uiImage)
						.resizable()
						.scaledToFit()
						.cornerRadius(16)
						.shadow(radius: 6)
				} else {
					Image(systemName: "camera")
						.resizable()
						.scaledToFit()
						.frame(height: 200)
						.foregroundColor(.gray)
				}
				
				// MARK: - Camera Name
				Text(camera.name.isEmpty ? "Unnamed Camera" : camera.name)
					.font(.largeTitle.bold())
				
				// MARK: - Specs Section
				VStack(alignment: .leading, spacing: 12) {
					Text("Specifications")
						.font(.title2.bold())
					
					specRow("Sensor", camera.sensor)
					specRow("Megapixels", camera.megapixels)
					specRow("Mount", camera.mount)
					specRow("ISO Range", camera.isoRange)
					specRow("Shutter Speed", camera.shutterSpeedRange)
					specRow("Video", camera.videoSpecs)
					specRow("Weight", camera.weight)
					
					Text("Notes")
						.font(.title2.bold())
					Text(camera.description_note)
						.foregroundColor(.secondary)
				}
				.padding()
				.background(.ultraThinMaterial)
				.cornerRadius(16)
				
				// MARK: - Add New Camera Button
				Button {
					createNewCamera()
				} label: {
					Label("Add New Camera", systemImage: "plus.circle.fill")
						.font(.title3.bold())
						.padding()
						.frame(maxWidth: .infinity)
						.background(Color.blue.opacity(0.9))
						.foregroundColor(.white)
						.cornerRadius(12)
				}
				.padding(.top, 20)
			}
			.padding()
		}
		.navigationTitle("Camera Details")
		.toolbar {
			Button("Edit") { isEditing = true }
		}
		.sheet(isPresented: $isEditing) {
			CameraEditView(camera: camera, mode: .edit)
		}
		.sheet(item: $newCamera) { cam in
			CameraEditView(camera: cam, mode: .add)
		}
		.toast(
			isPresented: $showToast,
			message: toastMessage,
			systemImage: toastIcon,
			color: toastColor
		)
	}
	
	// MARK: - Spec Row Component
	private func specRow(_ label: String, _ value: String) -> some View {
		HStack {
			Text(label).font(.headline)
			Spacer()
			Text(value).foregroundColor(.secondary)
		}
	}
	
	// MARK: - Create New Camera + Toast
	private func createNewCamera() {
		let cam = CameraModel(
			name: "",
			sensor: "",
			megapixels: "",
			mount: "",
			isoRange: "",
			shutterSpeedRange: "",
			videoSpecs: "",
			weight: "",
			description_note: ""
		)
		newCamera = cam
		context.insert(cam)
		
		toastMessage = "New camera created"
		toastIcon = "plus.circle"
		toastColor = .blue
		withAnimation { showToast = true }
	}
}

#Preview("Sample Camera") {
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container = try! ModelContainer(for: CameraModel.self, configurations: config)
	let context = container.mainContext
	
	let sample = CameraModel(
		name: "Sony A7 IV",
		sensor: "Full Frame",
		megapixels: "33 MP",
		mount: "Sony E",
		isoRange: "100–51200",
		shutterSpeedRange: "30s – 1/8000s",
		videoSpecs: "4K 60fps",
		weight: "658g",
		description_note: "A hybrid camera great for both photography and video."
	)
	
	context.insert(sample)
	
	return NavigationStack {
		CameraView(camera: sample)
	}
	.modelContainer(container)
}

#Preview("Empty Camera") {
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container = try! ModelContainer(for: CameraModel.self, configurations: config)
	
	let empty = CameraModel.example
	empty.name = ""
	
	return NavigationStack {
		CameraView(camera: empty)
	}
	.modelContainer(container)
}
