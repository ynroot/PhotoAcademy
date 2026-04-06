import SwiftUI

struct ToastView: View {
	let message: String
	let systemImage: String
	let color: Color
	
	var body: some View {
		HStack(spacing: 12) {
			Image(systemName: systemImage)
				.foregroundColor(.white)
			Text(message)
				.foregroundColor(.white)
				.bold()
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 12)
		.background(color.opacity(0.9))
		.cornerRadius(12)
		.shadow(radius: 4)
		.transition(.move(edge: .top).combined(with: .opacity))
	}
}
