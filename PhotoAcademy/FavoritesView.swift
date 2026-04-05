//
//  FavoritesView.swift
//  PhotoAcademy
//
//  Created by ynroot on 06/04/2026.
//

import SwiftUI

struct FavoritesView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "heart")
                    .font(.system(size: 48))
                    .foregroundColor(.pink.opacity(0.8))
                
                Text("No favorites yet")
                    .font(.title3.weight(.semibold))
                
                Text("Save your favorite photos and lessons here.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView()
}

