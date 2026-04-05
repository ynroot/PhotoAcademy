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
class PhotoViewModel: ObservableObject {
    @Published var photos: [PhotoExample] = []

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
            let decoded = try JSONDecoder().decode([PhotoExample].self, from: data)
            self.photos = decoded
        } catch {
            print("Error decoding JSON: \(error)")
        }
    }
}

