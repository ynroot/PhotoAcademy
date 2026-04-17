//
// ViewModel to load JSON
//  PhotoViewModel.swift
//  PhotoAcademy
//
//  Created by ynroot on 05/04/2026.
//

import Foundation
internal import Combine

@MainActor
class PhotoLoader: ObservableObject {
    @Published var photos: [Photo] = []

    init() {
        loadPhotos()
    }

    func loadPhotos() {
        guard let url = Bundle.main.url(forResource: "photo_examples", withExtension: "json") else {
            print("JSON file not found")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([Photo].self, from: data)
            self.photos = decoded
            
            print("✅ Successfully loaded \(photos.count) category")
//            for (index, photo) in photos.enumerated() {
//                print("   • [\(index)] \(photo.category) (\(photo.title))")
//            }
        } catch {
            print("Error decoding JSON: \(error)")
        }
    }
}

