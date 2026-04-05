//
//  MODEL
//  PhotoExample.swift
//  PhotoAcademy
//
//  Created by ynroot on 05/04/2026.
//

import Foundation
import SwiftData


struct PhotoExample: Identifiable, Codable {
    let id: UUID
    let title: String
    let imageName: String
    let aperture: String
    let shutterSpeed: String
    let iso: String
    let focalLength: String
    let camera: String
    let lens: String
    let description: String
    let tips: [String]
    let difficulty: String
    let category: String
    let categoryImage: String
}
