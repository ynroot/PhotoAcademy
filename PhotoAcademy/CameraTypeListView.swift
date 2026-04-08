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
        VStack(spacing: 12) {
            Image(cameraType.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(color: .black.opacity(0.1), radius: 8, y: 4)
            
            Text(cameraType.name)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 12, y: 6)
    }
}