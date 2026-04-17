//
//  CameraTypeListView.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import SwiftUI

struct CameraListView: View {
    @ObservedObject var viewModel: CameraLoader
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(viewModel.cameraTypes) { cameraType in
                    NavigationLink {
                        CameraDetailView(cameraType: cameraType)
                    } label: {
                        CameraTypeCard(cameraType: cameraType)
                    }
                    .contentShape(Rectangle())   // makes the whole card tappable
                    .simultaneousGesture(
                        TapGesture().onEnded {
                            HapticManager.soft()
                        }
                    )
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
            .categoryCardStyle()//global card style 	
    }
}

#Preview {
	NavigationStack {
		let mockVM = CameraLoader()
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
		
		return CameraListView(viewModel: mockVM)
	}
}


