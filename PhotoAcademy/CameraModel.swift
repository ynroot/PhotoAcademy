import Foundation
import SwiftData
import SwiftUI

@Model
class CameraModel {
	@Attribute(.unique) var id: UUID
	var name: String
	var imageData: Data?        // ← NEW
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
		imageData: Data? = nil,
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
		self.imageData = imageData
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
		imageData: nil,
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
