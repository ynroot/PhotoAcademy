//
//  Untitled.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

//import Foundation
//
//struct CameraModel: Identifiable, Codable {
//    let id: UUID
//    let name: String
//    let imageName: String
//    let sensor: String
//    let megapixels: String
//    let mount: String
//    let isoRange: String
//    let shutterSpeedRange: String
//    let videoSpecs: String
//    let weight: String
//    let description: String
//}
//
//extension CameraModel {
//    static let example = CameraModel(
//        id: .init(),
//        name: "Canon EOS R",
//        imageName: "canon_eos_r",
//        sensor: "Full Frame (35mm)",
//        megapixels: "30.3 MP",
//        mount: "RF Mount",
//        isoRange: "100 – 40,000",
//        shutterSpeedRange: "30s – 1/8000s",
//        videoSpecs: "4K UHD at 30fps",
//        weight: "660g",
//        description: "The Canon EOS R is a versatile full-frame mirrorless camera offering excellent image quality, strong autofocus performance, and compatibility with the RF lens system."
//    )
//}
//
//  CameraModel.swift
//  PhotoAcademy
//

import Foundation
import SwiftData

@Model
class CameraModel {
	@Attribute(.unique) var id: UUID
	var name: String
	var imageName: String
	var sensor: String
	var megapixels: String
	var mount: String
	var isoRange: String
	var shutterSpeedRange: String
	var videoSpecs: String
	var weight: String
	var description_note: String
	
	init(
		id: UUID = UUID(),
		name: String,
		imageName: String,
		sensor: String,
		megapixels: String,
		mount: String,
		isoRange: String,
		shutterSpeedRange: String,
		videoSpecs: String,
		weight: String,
		description_note: String
	) {
		self.id = id
		self.name = name
		self.imageName = imageName
		self.sensor = sensor
		self.megapixels = megapixels
		self.mount = mount
		self.isoRange = isoRange
		self.shutterSpeedRange = shutterSpeedRange
		self.videoSpecs = videoSpecs
		self.weight = weight
		self.description_note = description_note
	}
}

extension CameraModel {
	static let example = CameraModel(
		name: "Canon EOS R",
		imageName: "canon_eos_r",
		sensor: "Full Frame (35mm)",
		megapixels: "30.3 MP",
		mount: "RF Mount",
		isoRange: "100 – 40,000",
		shutterSpeedRange: "30s – 1/8000s",
		videoSpecs: "4K UHD at 30fps",
		weight: "660g",
		description_note: "The Canon EOS R is a versatile full-frame mirrorless camera offering excellent image quality, strong autofocus performance, and compatibility with the RF lens system."
	)
}
