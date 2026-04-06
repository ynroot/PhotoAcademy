import SwiftUI
import SwiftData

struct CameraListView: View {
	@Environment(\.modelContext) private var context
	@Query var cameras: [CameraModel]
	
	@State private var newCamera: CameraModel?
	
	var body: some View {
		NavigationStack {
			Group {
				if cameras.isEmpty {
					// MARK: - Empty State
					VStack(spacing: 20) {
						Image(systemName: "camera.badge.plus")
							.font(.system(size: 60))
							.foregroundColor(.gray)
						
						Text("No cameras yet")
							.font(.title2)
							.foregroundColor(.secondary)
						
						Button {
							createNewCamera()
						} label: {
							Label("Add Camera", systemImage: "plus.circle.fill")
								.font(.title2.bold())
								.padding()
								.frame(maxWidth: .infinity)
								.background(Color.blue.opacity(0.9))
								.foregroundColor(.white)
								.cornerRadius(12)
								.padding(.horizontal)
						}
					}
					.padding(.top, 80)
					
				} else {
					// MARK: - Camera List
					List {
						ForEach(cameras) { camera in
							NavigationLink {
								CameraView(camera: camera)
							} label: {
								Text(camera.name.isEmpty ? "Unnamed Camera" : camera.name)
							}
						}
						.onDelete { indexSet in
							indexSet.forEach { context.delete(cameras[$0]) }
						}
					}
				}
			}
			.navigationTitle("My Cameras")
			.toolbar {
				if !cameras.isEmpty {
					Button {
						createNewCamera()
					} label: {
						Image(systemName: "plus")
					}
				}
			}
			.sheet(item: $newCamera) { cam in
				CameraEditView(camera: cam, mode: .add)
			}
		}
	}
	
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
	}
}

#Preview {
	let config = ModelConfiguration(isStoredInMemoryOnly: true)
	let container = try! ModelContainer(for: CameraModel.self, configurations: config)
	
	return CameraListView()
		.modelContainer(container)
}
