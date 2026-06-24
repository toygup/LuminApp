import SwiftUI

struct UserDetailView: View {
    let userHandle: String
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    
    var currentUser: OtherUser {
        appState.otherUsers.first(where: { $0.handle == userHandle }) ??
        OtherUser(name: "Unknown", handle: userHandle, bio: "", image: "person.crop.circle.fill", followers: 0, isFollowed: false, musicDNA: [])
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray.opacity(0.6))
                }
            }
            .padding([.top, .trailing])
            
            HStack(spacing: 16) {
                Image(systemName: currentUser.image)
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.gray.opacity(0.7))
                    .clipShape(Circle())
                
                VStack(withAlignment: .leading, spacing: 4) {
                    Text(currentUser.name)
                        .font(.title3)
                        .bold()
                        .foregroundColor(.white)
                    
                    Text(currentUser.handle)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Button(action: {
                    appState.toggleFollow(for: currentUser.handle)
                }) {
                    Text(currentUser.isFollowed ? "Following" : "Follow")
                        .font(.subheadline)
                        .bold()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(currentUser.isFollowed ? Color.white.opacity(0.1) : Color.white)
                        .foregroundColor(currentUser.isFollowed ? .white : .black)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.3), lineWidth: currentUser.isFollowed ? 1 : 0)
                        )
                }
            }
            .padding(.horizontal)
            
            HStack(spacing: 20) {
                HStack(spacing: 4) {
                    Text("\(currentUser.followers)")
                        .font(.subheadline)
                        .bold()
                        .foregroundColor(.white)
                    Text("Followers")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal)
            
            Text(currentUser.bio)
                .font(.footnote)
                .foregroundColor(.white.opacity(0.8))
                .lineSpacing(3)
                .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                Text("\(currentUser.name)'s Music DNA")
                    .font(.subheadline)
                    .bold()
                    .foregroundColor(.gray)
                    .padding(.horizontal)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(currentUser.musicDNA, id: \.0) { genre, count, color in
                            HStack(spacing: 8) {
                                Image(systemName: "music.note")
                                    .foregroundColor(color)
                                Text(genre)
                                    .foregroundColor(.white)
                                Text("\(count)")
                                    .bold()
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.black.opacity(0.3))
                                    .cornerRadius(4)
                                    .foregroundColor(color)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(color.opacity(0.15))
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            
            Spacer()
        }
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}

extension VStack {
    init(withAlignment alignment: HorizontalAlignment, spacing: CGFloat? = nil, @ViewBuilder content: () -> Content) {
        self.init(alignment: alignment, spacing: spacing, content: content)
    }
}
