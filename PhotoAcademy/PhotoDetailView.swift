//
//  detail screen
//  PhotoDetailView.swift
//  PhotoAcademy
//
//  Created by ynroot on 05/04/2026.
//

import SwiftUI

struct PhotoDetailView: View {
    let photo: PhotoExample

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Image(photo.imageName)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)

                Group {
                    Text("Settings")
                        .font(.title2).bold()

                    HStack {
                        Label(photo.aperture, systemImage: "camera.aperture")
                        Label(photo.shutterSpeed, systemImage: "timer")
                        Label("ISO \(photo.iso)", systemImage: "sun.max")
                        Label(photo.focalLength, systemImage: "camera.metering.center.weighted")
                    }
                    .font(.subheadline)
                }

                Text(photo.description)
                    .font(.body)

                Text("Tips")
                    .font(.title2).bold()

                ForEach(photo.tips, id: \.self) { tip in
                    HStack(alignment: .top) {
                        Image(systemName: "lightbulb")
                        Text(tip)
                    }
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle(photo.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PhotoDetailView(photo: PhotoExample(
        id: UUID(),
        title: "Preview Photo",
        imageName: "portrait_window_light",
        aperture: "f/2.8",
        shutterSpeed: "1/160",
        iso: "400",
        focalLength: "50mm",
        camera: "Canon EOS R",
        lens: "RF 50mm f/1.8",
        description: "Preview description",
        tips: ["Tip 1", "Tip 2"],
        difficulty: "Beginner",
        category: "Portrait",
        categoryImage: "category_Portrait"
    ))
}
