//
//  CameraTypeDetailView.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import SwiftUI

struct CameraTypeDetailView: View {
    let cameraType: CameraType
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Hero Image
                Image(cameraType.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    .shadow(color: .black.opacity(0.2), radius: 20, y: 10)
                    .padding(.horizontal)
                
                // Header
                VStack(spacing: 8) {
                    Text(cameraType.name)
                        .font(.largeTitle.weight(.bold))
                    
                    Text(cameraType.category)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                }
                
                // Description
                VStack(alignment: .leading, spacing: 12) {
                    Text("Description")
                        .font(.title2.weight(.semibold))
                    
                    Text(cameraType.description)
                        .font(.body)
                        .lineSpacing(4)
                }
                
                // Pros
                VStack(alignment: .leading, spacing: 12) {
                    Label("Pros", systemImage: "checkmark.circle.fill")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.green)
                    
                    ForEach(cameraType.pros, id: \.self) { pro in
//                        Label(pro, systemImage: "checkmark.circle")
//                            .font(.body)
//                            .foregroundStyle(.green)
						ProsCard(pros: pro)
                    }
                }
                
                // Cons
                VStack(alignment: .leading, spacing: 12) {
                    Label("Cons", systemImage: "xmark.circle.fill")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.red)
                    
                    ForEach(cameraType.cons, id: \.self) { con in
                        ConsCard(cons: con)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(cameraType.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
struct TipsSection1: View {
	let tips: [String]
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			Label("xxxx", systemImage: "lightbulb.fill")
				.font(.title2.weight(.semibold))
				.foregroundStyle(.orange)
			
			ForEach(tips, id: \.self) { tip in
				TipCard(tip: tip)
			}
		}
	}
}

struct ProsCard: View {
	let pros: String
	
	var body: some View {
		HStack(spacing: 16) {
			Image(systemName: "lightbulb.fill")
				.font(.title2)
				.foregroundStyle(.green)
				.frame(width: 44, height: 44)
				.background(.green.opacity(0.1))
				.clipShape(Circle())
			
			Text(pros)
				.font(.body)
				.foregroundStyle(.primary)
			
			Spacer()
		}
		.padding(20)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 16))
	}
}

struct ConsCard: View {
	let cons: String
	
	var body: some View {
		HStack(spacing: 16) {
			Image(systemName: "lightbulb.fill")
				.font(.title2)
				.foregroundStyle(.red)
				.frame(width: 44, height: 44)
				.background(.red.opacity(0.1))
				.clipShape(Circle())
			
			Text(cons)
				.font(.body)
				.foregroundStyle(.primary)
			
			Spacer()
		}
		.padding(20)
		.background(.ultraThinMaterial)
		.clipShape(RoundedRectangle(cornerRadius: 16))
	}
}

