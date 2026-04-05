import SwiftUI

struct CategoryDetailView: View {
    let category: String
    let photos: [PhotoExample]
    
    var body: some View {
        let columns = [GridItem(.flexible()), GridItem(.flexible())]
        
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(photos) { photo in
                    NavigationLink(destination: PhotoDetailView(photo: photo)) {
                        ZStack(alignment: .bottom) {
                            Image(photo.imageName)
                                .resizable()
                                .aspectRatio(1, contentMode: .fill)
                                .frame(height: 120)
                                .clipped()
                                .cornerRadius(16)
                            Text(photo.title)
                                .font(.body).bold()
                                .foregroundColor(.white)
                                .shadow(radius: 4)
                                .padding(.bottom, 8)
                                .frame(maxWidth: .infinity)
                                .background(
                                    Rectangle()
                                        .fill(Color.black.opacity(0.3))
                                        .frame(height: 32)
                                        .cornerRadius(16, corners: [.bottomLeft, .bottomRight])
                                        .padding(.bottom, -8)
                                )
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle(category)
    }
}

#Preview {
    CategoryDetailView(
        category: "Portrait",
        photos: [
            PhotoExample(
                id: UUID(),
                title: "Preview Photo",
                imageName: "portrait_window_light",
                aperture: "f/2.8",
                shutterSpeed: "1/160",
                iso: "400",
                focalLength: "50mm",
                camera: "Canon EOS R",
                lens: "RF 50mm f/1.8",
                description: "Preview description",
                tips: ["Tip 1", "Tip 2"],
                difficulty: "Beginner",
                category: "Portrait",
                categoryImage: "category_Portrait"
            )
        ]
    )
}
