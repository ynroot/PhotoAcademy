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
                     
                        
                        ZStack(alignment: .bottomLeading) {
                            Image(photo.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 180, height: 180)
                                .clipped()

                            Text(photo.title)
                                .font(.headline.weight(.heavy))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.bottom, 16)
								.shadow(color: .black.opacity(0.9),
										radius: 6,
										x: 0,
										y: 3)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 160)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .contentShape(Rectangle())
                        .frame(maxWidth: .infinity, alignment: .center)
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
