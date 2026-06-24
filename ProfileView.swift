import SwiftUI
import PhotosUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    let userName = "Toygu Pehlivanoglu"
    let userHandle = "@toygu"
    let userBio = "Computer Engineering student. Techno enthusiast & late-night explorer. Tracking beats and loyalty spots."
    
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var profileImage: Image? = nil
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 16) {
                        PhotosPicker(selection: $selectedItem, matching: .images) {
                            if let profileImage = profileImage {
                                profileImage
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 70, height: 70)
                                    .clipShape(Circle())
                            } else {
                                Image(systemName: "person.crop.circle.fill")
                                    .resizable()
                                    .frame(width: 70, height: 70)
                                    .foregroundColor(.gray.opacity(0.7))
                                    .clipShape(Circle())
                            }
                        }
                        .onChange(of: selectedItem) { _, newValue in
                            Task {
                                if let data = try? await newValue?.loadTransferable(type: Data.self) {
                                    #if os(macOS)
                                    if let nsImage = NSImage(data: data) {
                                        profileImage = Image(nsImage: nsImage)
                                    }
                                    #else
                                    if let uiImage = UIImage(data: data) {
                                        profileImage = Image(uiImage: uiImage)
                                    }
                                    #endif
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(userName)
                                .font(.headline)
                                .bold()
                                .foregroundColor(.white)
                            
                            Text(userHandle)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    HStack(spacing: 16) {
                        HStack(spacing: 4) {
                            Text("\(appState.followingCount)")
                                .font(.footnote)
                                .bold()
                                .foregroundColor(.white)
                            Text("Following")
                                .font(.footnote)
                                .foregroundColor(.gray)
                        }
                        
                        HStack(spacing: 4) {
                            Text("\(appState.followerCount)")
                                .font(.footnote)
                                .bold()
                                .foregroundColor(.white)
                            Text("Followers")
                                .font(.footnote)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal)
                    
                    Text(userBio)
                        .font(.footnote)
                        .foregroundColor(.white.opacity(0.8))
                        .lineSpacing(2)
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("My Personal Music DNA")
                            .font(.caption)
                            .bold()
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(appState.personalMusicDNA, id: \.0) { genre, count, color in
                                    HStack(spacing: 6) {
                                        Image(systemName: "music.note")
                                            .font(.footnote)
                                        Text(genre)
                                            .font(.footnote)
                                        Text("\(count)")
                                            .font(.footnote)
                                            .bold()
                                            .padding(.horizontal, 4)
                                            .padding(.vertical, 1)
                                            .background(Color.black.opacity(0.3))
                                            .cornerRadius(4)
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(color.opacity(0.15))
                                    .foregroundColor(color)
                                    .cornerRadius(8)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                .padding(.top)
            }
            .background(Color.black)
            .navigationTitle("Profile")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }
}
