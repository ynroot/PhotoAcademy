//
//  Untitled.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

import Foundation

struct CameraModel: Identifiable, Codable {
    let id: UUID
    let name: String
    let imageName: String
    let sensor: String
    let megapixels: String
    let mount: String
    let isoRange: String
    let shutterSpeedRange: String
    let videoSpecs: String
    let weight: String
    let description: String
}

extension CameraModel {
    static let example = CameraModel(
        id: .init(),
        name: "Canon EOS R",
        imageName: "canon_eos_r",
        sensor: "Full Frame (35mm)",
        megapixels: "30.3 MP",
        mount: "RF Mount",
        isoRange: "100 – 40,000",
        shutterSpeedRange: "30s – 1/8000s",
        videoSpecs: "4K UHD at 30fps",
        weight: "660g",
        description: "The Canon EOS R is a versatile full-frame mirrorless camera offering excellent image quality, strong autofocus performance, and compatibility with the RF lens system."
    )
}
