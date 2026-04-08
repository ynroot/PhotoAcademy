//
//  CameraTypeListView.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import SwiftUI

struct CameraTypeListView: View {
    @ObservedObject var viewModel: CameraTypeViewModel
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(viewModel.cameraTypes) { cameraType in
                    NavigationLink {
                        CameraTypeDetailView(cameraType: cameraType)
                    } label: {
                        CameraTypeCard(cameraType: cameraType)
                    }
                }
            }
            .padding()
        }
    }
}

struct CameraTypeCard: View {
    let cameraType: CameraType
    
    var body: some View {
		
			
			
			ZStack(alignment: .bottomLeading) {
				Image(cameraType.imageName)
					.resizable()
					.scaledToFill()
					.frame(width: 180, height: 180)
					.clipped()
				
				Text(cameraType.name)
					.font(.headline.weight(.heavy))
					.shadow(radius: 12)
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

#Preview {
	NavigationStack {
		let mockVM = CameraTypeViewModel()
		mockVM.cameraTypes = [
			CameraType(
				id: 7,
				category: "Everyday_Use",
				name: "Instant Cameras",
				imageName: "instant",
				description: "Fun, compact cameras that print photos instantly for nostalgic appeal.",
				pros: [
					"Instant printed photos",
					"Easy to use",
					"Great for events and travel"
				],
				cons: [
					"Film can be pricey",
					"Limited settings",
					"Lower image resolution"
				]
			)
		]
		
		return CameraTypeListView(viewModel: mockVM)
	}
}


