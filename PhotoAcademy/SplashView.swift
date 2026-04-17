import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity = 0.0

    // UserDefaults key
    private let hasLaunchedKey = "has_launched_before"

    var body: some View {
        // If already launched before → skip splash
        if hasLaunchedBefore() {
            ContentView()
        } else {
            splashScreen
        }
    }

    // MARK: - Splash Screen
    private var splashScreen: some View {
        VStack(spacing: 20) {
            Image(systemName: "camera.aperture")
                .font(.system(size: 80))
                .foregroundColor(.blue)
                .opacity(opacity)
                .animation(.easeIn(duration: 1), value: opacity)

            Text("PhotoAcademy")
                .font(.largeTitle.bold())
                .opacity(opacity)
                .animation(.easeIn(duration: 1.2), value: opacity)

            ProgressView("Loading…")
                .padding(.top, 20)
        }
        .onAppear {
            opacity = 1.0

            // Simulated loading time
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                markAsLaunched()
                withAnimation {
                    isActive = true
                }
            }
        }
        .fullScreenCover(isPresented: $isActive) {
            ContentView()
        }
    }

    // MARK: - Launch Tracking
    private func hasLaunchedBefore() -> Bool {
        UserDefaults.standard.bool(forKey: hasLaunchedKey)
    }

    private func markAsLaunched() {
        UserDefaults.standard.set(true, forKey: hasLaunchedKey)
    }
}

#Preview {
    SplashView()
}

