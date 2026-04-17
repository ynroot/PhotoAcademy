//
//  CameraTypeViewModel.swift
//  PhotoAcademy
//	load cameras type from json file
//  Created by ynroot on 08/04/2026.
//


import Foundation
import SwiftUI
internal import Combine

@MainActor
class CameraLoader: ObservableObject {
    @Published var cameraTypes: [CameraType] = []
    
    private let jsonFileName = "camera_examples"
    
    func loadCameraTypes() async {
        guard let url = Bundle.main.url(forResource: jsonFileName, withExtension: "json") else {
			print("❌ JSON file not found: \(jsonFileName).json")

            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(CameraTypesResponse.self, from: data)
            self.cameraTypes = response.cameraTypes.sorted { $0.category < $1.category }
            
            print("✅ Successfully loaded \(cameraTypes.count) camera types")
//            for (index, cam) in cameraTypes.enumerated() {
//                print("   • [\(index)] \(cam.category) (\(cam.name))")
//            }
        } catch {
			print("❌ Error loading JSON: \(error)")

        }
    }
}
