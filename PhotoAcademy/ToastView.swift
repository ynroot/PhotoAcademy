//
//  ToastView.swift
//  PhotoAcademy
//
//  Created by ynroot on 12/04/2026.
//


import SwiftUI



struct ToastView: View {
    let message: String

    var body: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
            Text(message)
                .font(.headline)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 20)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(radius: 5)
    }
    
    
}
