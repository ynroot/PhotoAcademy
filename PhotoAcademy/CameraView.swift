//
//  CameraDetailsView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

import SwiftUI

struct CameraView: View {
    let camera: CameraModel   // A model you will define below
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Camera Image
                    Image(camera.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .cornerRadius(16)
                        .shadow(radius: 6)
                    
                    // Camera Name
                    Text(camera.name)
                        .font(.largeTitle.bold())
                        .padding(.top, 8)
                    
                    // Specs Section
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
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(16)
                    
                    // Description
                    VStack(alignment: .leading, spacing: 12) {
                        Text("About This Camera")
                            .font(.title2.bold())
                        
                        Text(camera.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 40)
                }
                .padding()
            }
            .navigationTitle("Camera Details")
        }
    }
    
    // MARK: - Spec Row Component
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
    CameraView(camera: CameraModel.example)
}
