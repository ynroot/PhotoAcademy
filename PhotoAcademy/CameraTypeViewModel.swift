//
//  CameraTypeViewModel.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import Foundation
import SwiftUI
internal import Combine

@MainActor
class CameraTypeViewModel: ObservableObject {
    @Published var cameraTypes: [CameraType] = []
    
    private let jsonFileName = "camera_examples"
    
    func loadCameraTypes() async {
        guard let url = Bundle.main.url(forResource: jsonFileName, withExtension: "json") else {
//            print("❌ JSON file not found: \$jsonFileName).json")
			print("❌ JSON file not found: \(jsonFileName).json")

            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(CameraTypesResponse.self, from: data)
            self.cameraTypes = response.cameraTypes.sorted { $0.category < $1.category }
        } catch {
//            print("❌ Error loading JSON: \$error)")
			print("❌ Error loading JSON: \(error)")

        }
    }
}
