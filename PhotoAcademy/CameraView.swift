//
//  CameraTypeView.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import SwiftUI

struct CameraView: View {
	
	@StateObject private var viewModel = CameraViewModel()
	
	var body: some View {
		NavigationStack {
			CameraListView(viewModel: viewModel)
				.navigationTitle("Cameras")
		}
		.task {
			await viewModel.loadCameraTypes()
		}
	}
	
	

}

#Preview {
	CameraView()
}

