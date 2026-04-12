import Foundation

struct TipModel: Identifiable, Codable {
	let id: Int
	let title: String
	let key_points: [String]
	let description: String
}
