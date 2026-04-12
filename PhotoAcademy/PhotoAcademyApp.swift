//
//  PhotoAcademyApp.swift
//  PhotoAcademy
//
//  Created by ynroot on 05/04/2026.
//

import SwiftUI
import SwiftData

@main
struct PhotoAcademyApp: App {
    

    var body: some Scene {
        WindowGroup {
			SplashView()
        }
        .modelContainer(for: TaskModel.self)

		
    }
}

