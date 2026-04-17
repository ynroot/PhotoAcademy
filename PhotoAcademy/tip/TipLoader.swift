//
//  TipLoader.swift
//  PhotoAcademy
//
//  Created by ynroot on 17/04/2026.
//


import Foundation

struct TipLoader {

    static func loadTips() -> [Tip] {
        guard let url = Bundle.main.url(forResource: "tip_examples", withExtension: "json") else {
            print("❌ tip_examples.json not found in bundle")
            return []
        }

        do {
            let data = try Data(contentsOf: url)

            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .useDefaultKeys

            let tips = try decoder.decode([Tip].self, from: data)

            print("✅ Successfully loaded \(tips.count) tips")
//            for (index, tip) in tips.enumerated() {
//                print("   • [\(index)] \(tip.title)")
//            }

            return tips

        } catch DecodingError.keyNotFound(let key, let context) {
            print("❌ Missing key:", key.stringValue)
            print("   → Path:", context.codingPath.map { $0.stringValue })
            print("   → Debug:", context.debugDescription)

        } catch DecodingError.typeMismatch(let type, let context) {
            print("❌ Type mismatch:", type)
            print("   → Path:", context.codingPath.map { $0.stringValue })
            print("   → Debug:", context.debugDescription)

        } catch DecodingError.valueNotFound(let type, let context) {
            print("❌ Value not found:", type)
            print("   → Path:", context.codingPath.map { $0.stringValue })
            print("   → Debug:", context.debugDescription)

        } catch DecodingError.dataCorrupted(let context) {
            print("❌ Data corrupted")
            print("   → Debug:", context.debugDescription)

        } catch {
            print("❌ Unknown decoding error:", error.localizedDescription)
        }

        return []
    }
}

//MARK: simple version
//private func loadTips() {
//    guard let url = Bundle.main.url(forResource: "tip_examples", withExtension: "json") else {
//        print("❌ tip_examples.json not found in bundle")
//        return
//    }
//    
//    do {
//        let data = try Data(contentsOf: url)
//        tips = try JSONDecoder().decode([Tip].self, from: data)
//    } catch {
//        print("❌ Failed to decode tip_examples.json:", error)
//    }
//}
