import SwiftUI

struct ToastModifier: ViewModifier {
	@Binding var isPresented: Bool
	let message: String
	let systemImage: String
	let color: Color
	
	func body(content: Content) -> some View {
		ZStack {
			content
			
			if isPresented {
				VStack {
					ToastView(message: message, systemImage: systemImage, color: color)
					Spacer()
				}
				.padding(.top, 20)
				.onAppear {
					DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
						withAnimation {
							isPresented = false
						}
					}
				}
			}
		}
		.animation(.spring(), value: isPresented)
	}
}

extension View {
	func toast(
		isPresented: Binding<Bool>,
		message: String,
		systemImage: String = "checkmark.circle",
		color: Color = .green
	) -> some View {
		self.modifier(ToastModifier(isPresented: isPresented, message: message, systemImage: systemImage, color: color))
	}
}
