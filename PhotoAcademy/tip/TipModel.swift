import Foundation

struct Tip: Identifiable, Codable {
	let id: Int
	let title: String
	let keyPoints: [String]
	let descriptionText: String
}
