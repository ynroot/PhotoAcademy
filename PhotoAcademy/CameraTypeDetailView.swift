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
                    .frame(height: 300)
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
                        Label(pro, systemImage: "checkmark.circle")
                            .font(.body)
                            .foregroundStyle(.green)
                    }
                }
                
                // Cons
                VStack(alignment: .leading, spacing: 12) {
                    Label("Cons", systemImage: "xmark.circle.fill")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.red)
                    
                    ForEach(cameraType.cons, id: \.self) { con in
                        Label(con, systemImage: "xmark.circle")
                            .font(.body)
                            .foregroundStyle(.red)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(cameraType.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}