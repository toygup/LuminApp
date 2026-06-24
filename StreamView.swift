import SwiftUI

struct IdentifiableHandle: Identifiable {
    let id = UUID()
    let handle: String
}

struct StreamView: View {
    @EnvironmentObject var appState: AppState
    @State private var timelineFilter = "For You"
    @State private var activeHandle: IdentifiableHandle? = nil
    @State private var showNewPostSheet = false
    
    @State private var showDeleteAlert = false
    @State private var postToDelete: UUID? = nil
    
    var smartTimelinePosts: [Post] {
        if timelineFilter == "For You" {
            return appState.posts.sorted { (post1, post2) -> Bool in
                let p1Match = appState.userInterests.contains(post1.musicGenre)
                let p2Match = appState.userInterests.contains(post2.musicGenre)
                if p1Match && !p2Match { return true }
                if !p1Match && p2Match { return false }
                return true
            }
        } else {
            return appState.posts
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    Button(action: { withAnimation { timelineFilter = "For You" } }) {
                        VStack(spacing: 8) {
                            Text("For You")
                                .font(.subheadline)
                                .bold()
                                .foregroundColor(timelineFilter == "For You" ? .white : .gray)
                            Capsule()
                                .fill(timelineFilter == "For You" ? Color.purple : Color.clear)
                                .frame(height: 3)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    
                    Button(action: { withAnimation { timelineFilter = "All" } }) {
                        VStack(spacing: 8) {
                            Text("All")
                                .font(.subheadline)
                                .bold()
                                .foregroundColor(timelineFilter == "All" ? .white : .gray)
                            Capsule()
                                .fill(timelineFilter == "All" ? Color.purple : Color.clear)
                                .frame(height: 3)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.top, 8)
                .background(Color.black)
                
                Divider()
                    .background(Color.white.opacity(0.1))
                
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(smartTimelinePosts) { post in
                            TwitterSwarmPostCard(
                                post: post,
                                onFlame: {
                                    appState.togglePostFlame(for: post.id)
                                },
                                onUserTap: {
                                    activeHandle = IdentifiableHandle(handle: post.userHandle)
                                },
                                onDeleteTrigger: { id in
                                    postToDelete = id
                                    showDeleteAlert = true
                                }
                            )
                            Divider()
                                .background(Color.white.opacity(0.08))
                        }
                    }
                }
                .background(Color.black)
            }
            .navigationTitle("Timeline")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showNewPostSheet = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.purple)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .sheet(isPresented: $showNewPostSheet) {
                NewPostView(appState: appState)
            }
            .sheet(item: $activeHandle) { identHandle in
                UserDetailView(userHandle: identHandle.handle, appState: appState)
                    .presentationDetents([.medium])
            }
            .alert("Gönderiyi Sil", isPresented: $showDeleteAlert) {
                Button("İptal", role: .cancel) { postToDelete = nil }
                Button("Sil", role: .destructive) {
                    if let id = postToDelete {
                        withAnimation {
                            appState.deletePost(id: id)
                        }
                    }
                    postToDelete = nil
                }
            } message: {
                Text("Bu gönderiyi silmek istediğinize emin misiniz? Bu işlem geri alınamaz.")
            }
        }
    }
}

struct TwitterSwarmPostCard: View {
    let post: Post
    var onFlame: () -> Void
    var onUserTap: () -> Void
    var onDeleteTrigger: (UUID) -> Void
    
    var ratingColor: Color {
        switch post.performerRating {
        case 1: return Color.green
        case 2: return Color.purple
        default: return Color.red
        }
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Button(action: onUserTap) {
                Image(systemName: post.userImage)
                    .resizable()
                    .frame(width: 42, height: 42)
                    .foregroundColor(.gray.opacity(0.7))
                    .clipShape(Circle())
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .center, spacing: 4) {
                    Button(action: onUserTap) {
                        HStack(spacing: 4) {
                            Text(post.userName)
                                .font(.subheadline)
                                .bold()
                                .foregroundColor(.white)
                            
                            Text(post.userHandle)
                                .font(.caption)
                                .foregroundColor(.gray)
                            
                            Text("•")
                                .foregroundColor(.gray)
                            
                            Text(post.timeAgo)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    Spacer()
                    
                    Menu {
                        if post.userHandle == "@toygu" {
                            Button(role: .destructive, action: {
                                onDeleteTrigger(post.id)
                            }) {
                                Label("Delete Post", systemImage: "trash")
                            }
                        } else {
                            Button(action: {}) {
                                Label("Mute \(post.userHandle)", systemImage: "speaker.slash")
                            }
                            Button(action: {}) {
                                Label("Report Post", systemImage: "flag")
                            }
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.gray)
                            .padding(4)
                    }
                    .menuStyle(BorderlessButtonMenuStyle())
                    .padding(.trailing, 4)
                }
                
                HStack(spacing: 4) {
                    Image(systemName: "mappin.and.ellipse")
                        .font(.caption2)
                        .foregroundColor(.purple)
                    Text(post.venueName)
                        .font(.caption)
                        .bold()
                        .foregroundColor(.purple)
                }
                
                Text(post.content)
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.9))
                
                if let urlString = post.postImageURL, let url = URL(string: urlString) {
                    AsyncImage(url: url) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(maxWidth: .infinity)
                                .frame(height: 180)
                                .cornerRadius(12)
                                .clipped()
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 4) {
                        Image(systemName: "play.circle.fill")
                            .font(.caption2)
                            .foregroundColor(.blue)
                        Text("Now playing: \(post.currentSong)")
                            .font(.system(size: 11))
                            .foregroundColor(.blue.opacity(0.8))
                    }
                    
                    HStack(spacing: 4) {
                        ForEach(1...3, id: \.self) { index in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(index <= post.performerRating ? ratingColor : Color.white.opacity(0.1))
                                .frame(width: 32, height: 4)
                        }
                    }
                }
                
                Button(action: onFlame) {
                    HStack(spacing: 6) {
                        Image(systemName: post.isFlamed ? "flame.fill" : "flame")
                            .foregroundColor(post.isFlamed ? .orange : .gray)
                        Text(post.isFlamed ? "Flamed" : "Boost Flame")
                            .font(.caption)
                            .bold()
                            .foregroundColor(post.isFlamed ? .orange : .gray)
                    }
                }
                .buttonStyle(PlainButtonStyle())
                .padding(.top, 6)
            }
        }
        .padding(16)
    }
}
