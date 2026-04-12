//
//  ContentView.swift
//  PhotoAcademy
//
//  Created by ynroot on 05/04/2026.
//

import SwiftUI

struct PhotoCategoryView: View {
    @StateObject private var viewModel = PhotoViewModel()
    
    private var categories: [String] {
        let set = Set(viewModel.photos.map { $0.category })
        return Array(set).sorted()
    }
    
//    private var columns: [GridItem] {
//        [GridItem(.flexible()), GridItem(.flexible())]
//    }
	
	private let columns = [
		GridItem(.flexible(), spacing: 16),
		GridItem(.flexible(), spacing: 16)
	]
	
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(categories, id: \.self) { category in
                        let filteredPhotos = viewModel.photos.filter { $0.category == category }
                        if let photo = filteredPhotos.first {
                            NavigationLink(destination: CategoryDetailView(category: category, photos: filteredPhotos)) {
                                ZStack(alignment: .bottomLeading) {
                                    Image(photo.categoryImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 180, height: 180)
                                        .clipped()

                                    Text(category)
                                        .font(.headline.weight(.heavy))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.bottom, 16)
										.shadow(color: .black.opacity(0.9),
												radius: 6,
												x: 0,
												y: 3)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 160)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .contentShape(Rectangle())
                                .frame(maxWidth: .infinity, alignment: .center)
                                
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Photography")
        }
    }
}

#Preview {
    ContentView()
}

// Extension for cornerRadius on specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

