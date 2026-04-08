//
//  SplashView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//


import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity = 0.0
    
    var body: some View {
        if isActive {
            ContentView()   // your main view
        } else {
            VStack(spacing: 20) {
                Image(systemName: "camera.aperture")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                    .opacity(opacity)
                    .animation(.easeIn(duration: 1), value: opacity)
                
                Text("PhotoAcademy")
                    .font(.largeTitle.bold())
                    .opacity(opacity)
                    .animation(.easeIn(duration: 1.2), value: opacity)
                
                ProgressView("Loading…")
                    .padding(.top, 20)
            }
            .onAppear {
                opacity = 1.0
                
                // Simulated loading time
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}
#Preview{
	SplashView()
}
