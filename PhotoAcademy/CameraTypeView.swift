//
//  CameraTypeView.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import SwiftUI

struct CameraTypeView: View {
	@StateObject private var viewModel = CameraTypeViewModel()
	
	var body: some View {
		NavigationStack {
			CameraTypeListView(viewModel: viewModel)
				.navigationTitle("Camera Types")
		}
		.task {
			await viewModel.loadCameraTypes()
		}
	}
	
	

}

#Preview {
	CameraTypeView()
}
