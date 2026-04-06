//
//  CameraListView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//


//
//  CameraListView.swift
//  PhotoAcademy
//

import SwiftUI
import SwiftData

struct CameraListView: View {
    @Environment(\.modelContext) private var context
    @Query var cameras: [CameraModel]

    var body: some View {
        NavigationStack {
            List {
                ForEach(cameras) { camera in
                    NavigationLink {
                        CameraView(camera: camera)
                    } label: {
                        Text(camera.name)
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        context.delete(cameras[index])
                    }
                }
            }
            .navigationTitle("My Cameras")
            .toolbar {
                Button {
					let newCamera = CameraModel(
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
					context.insert(newCamera)

                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: CameraModel.self, configurations: config)

    return CameraListView()
        .modelContainer(container)
}
