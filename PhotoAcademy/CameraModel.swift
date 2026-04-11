//
//  CameraType.swift
//  PhotoAcademy
//
//  Created by ynroot on 08/04/2026.
//


import Foundation

struct CameraTypesResponse: Codable {
	let cameraTypes: [CameraType]
}

struct CameraType: Identifiable, Codable {
	let id: Int
	let category: String
	let name: String
	let imageName: String
	let description: String
	let pros: [String]
	let cons: [String]
}
