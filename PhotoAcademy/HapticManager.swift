//
//  HapticManager.swift
//  PhotoAcademy
//
//  Created by ynroot on 17/04/2026.
//


import UIKit

struct HapticManager {

    private static func log(_ type: String) {
        print("vibrate (\(type))")
    }

    static func soft() {
        log("soft")
        UIImpactFeedbackGenerator(style: .soft).impactOccurred()
    }

    static func light() {
        log("light")
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    static func medium() {
        log("medium")
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    static func success() {
        log("success")
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}

