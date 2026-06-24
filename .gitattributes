import SwiftUI
import Combine
import CoreLocation

struct OtherUser: Identifiable {
    let id = UUID()
    let name: String
    let handle: String
    let bio: String
    let image: String
    var followers: Int
    var isFollowed: Bool
    let musicDNA: [(String, Int, Color)]
}

class AppState: ObservableObject {
    @Published var venues: [Venue] = [
        Venue(name: "Klein Phönix", address: "Maslak, Istanbul", phoneNumber: "+90 212...", coordinate: CLLocationCoordinate2D(latitude: 41.11, longitude: 29.02), musicGenre: "Techno", flames: 240),
        Venue(name: "Ferah Meyhane", address: "Kadikoy, Istanbul", phoneNumber: "+90 216...", coordinate: CLLocationCoordinate2D(latitude: 40.99, longitude: 29.03), musicGenre: "Arabesk", flames: 18),
        Venue(name: "Dorock XL Kadikoy", address: "Kadikoy, Istanbul", phoneNumber: "+90 216...", coordinate: CLLocationCoordinate2D(latitude: 40.98, longitude: 29.02), musicGenre: "Live Music", flames: 112),
        Venue(name: "Hypnos Club", address: "Maslak, Istanbul", phoneNumber: "+90 212...", coordinate: CLLocationCoordinate2D(latitude: 41.10, longitude: 29.01), musicGenre: "Techno", flames: 150),
        Venue(name: "Zorlu PSM", address: "Besiktas, Istanbul", phoneNumber: "+90 212...", coordinate: CLLocationCoordinate2D(latitude: 41.06, longitude: 29.01), musicGenre: "Live Music", flames: 310),
        Venue(name: "Babylon Bomonti", address: "Sisli, Istanbul", phoneNumber: "+90 212...", coordinate: CLLocationCoordinate2D(latitude: 41.05, longitude: 28.98), musicGenre: "Rap", flames: 95),
        Venue(name: "Lucca Bebek", address: "Besiktas, Istanbul", phoneNumber: "+90 212...", coordinate: CLLocationCoordinate2D(latitude: 41.04, longitude: 29.04), musicGenre: "Pop", flames: 142)
    ]
    
    @Published var posts: [Post] = [
        Post(venueName: "Klein Phönix", userName: "Can Yilmaz", userHandle: "@canyilmaz", userImage: "person.crop.circle.fill", timeAgo: "2m", content: "The set tonight is unreal! Friday night is absolutely popping off here. Sound system and visuals are on another level. 🔥🚀", postImageURL: "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?auto=format&fit=crop&w=800&q=80", musicGenre: "Techno", currentSong: "Ben Böhmer - Beyond Beliefs", performerRating: 3, isFlamed: false),
        Post(venueName: "Ferah Meyhane", userName: "Merve Demir", userHandle: "@mervedemir", userImage: "person.crop.circle.fill", timeAgo: "15m", content: "The appetizers are incredible, and the nostalgic Turkish background tracks create the perfect vibe for a deep conversation. Checked in with the crew! 🥂", postImageURL: "https://images.unsplash.com/photo-1533777857889-4be7c70b33f7?auto=format&fit=crop&w=800&q=80", musicGenre: "Arabesk", currentSong: "Müslüm Gürses - Unutamadım", performerRating: 2, isFlamed: false),
        Post(venueName: "Dorock XL Kadikoy", userName: "Doruk Kaya", userHandle: "@dorukkaya", userImage: "person.crop.circle.fill", timeAgo: "22m", content: "Live rock performance is absolutely rocking the stage right now! The venue is getting packed fast, barely found a spot.", postImageURL: "https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?auto=format&fit=crop&w=800&q=80", musicGenre: "Live Music", currentSong: "Duman - Senden Daha Güzel", performerRating: 1, isFlamed: false),
        Post(venueName: "Hypnos Club", userName: "Batuhan Avci", userHandle: "@batuhann", userImage: "person.crop.circle.fill", timeAgo: "45m", content: "Dancing until sunrise! Techno rhythms are flowing beautifully tonight.", postImageURL: nil, musicGenre: "Techno", currentSong: "Charlotte de Witte - Overdrive", performerRating: 3, isFlamed: false)
    ]
    
    @Published var otherUsers: [OtherUser] = [
        OtherUser(name: "Can Yilmaz", handle: "@canyilmaz", bio: "Techno is a lifestyle. Traveling the world for dark basements and crisp sound systems. 🎧", image: "person.crop.circle.fill", followers: 1420, isFollowed: false, musicDNA: [("Techno", 85, .purple), ("Live Music", 12, .blue), ("Arabesk", 0, .orange)]),
        OtherUser(name: "Merve Demir", handle: "@mervedemir", bio: "Geleneksel tatlar ve derin sohbetler. Kadıköy sokakları vazgeçilmezim. ☕✨", image: "person.crop.circle.fill", followers: 890, isFollowed: false, musicDNA: [("Arabesk", 74, .orange), ("Live Music", 30, .blue), ("Techno", 5, .purple)]),
        OtherUser(name: "Doruk Kaya", handle: "@dorukkaya", bio: "Gitar tonları ve canlı sahne enerjisi. Dorock XL benim ikinci evim. 🎸", image: "person.crop.circle.fill", followers: 650, isFollowed: false, musicDNA: [("Live Music", 92, .blue), ("Techno", 10, .purple), ("Arabesk", 4, .orange)]),
        OtherUser(name: "Batuhan Avci", handle: "@batuhann", bio: "Late night explorer. Always seeking high energy dancefloors.", image: "person.crop.circle.fill", followers: 1105, isFollowed: false, musicDNA: [("Techno", 68, .purple), ("Live Music", 22, .blue), ("Arabesk", 1, .orange)])
    ]
    
    @Published var followerCount: Int = 342
    @Published var followingCount: Int = 189
    
    var userInterests = ["Techno", "Live Music", "Rap"]
    
    let globalSongDatabase: [String] = [
        "Ben Böhmer - Beyond Beliefs",
        "Ben Böhmer - Strangers",
        "Charlotte de Witte - Overdrive",
        "Charlotte de Witte - High Street",
        "Amelie Lens - Breathe",
        "Amelie Lens - Falling",
        "Boris Brejcha - Gravity",
        "Boris Brejcha - Space Diver",
        "Müslüm Gürses - Unutamadım",
        "Müslüm Gürses - Affet",
        "Sezen Aksu - Kaçın Kurası",
        "Sezen Aksu - Tükeneceğiz",
        "Duman - Senden Daha Güzel",
        "Duman - Aman Aman",
        "Mor ve Ötesi - Cambaz",
        "Mor ve Ötesi - Bir Derdim Var",
        "Motive - Ömrüm",
        "Motive - 10MG",
        "Ezhel - Felaket",
        "Ezhel - Geceler",
        "Tarkan - Şımarık",
        "Tarkan - Yolla",
        "Peggy Gou - It Makes You Forget",
        "Rufus Du Sol - Innerbloom",
        "Anyma - Consciousness",
        "Tales Of Us - Nova"
    ]
    
    var personalMusicDNA: [(String, Int, Color)] {
        let technoFlames = posts.filter { $0.musicGenre == "Techno" && $0.isFlamed }.count
        let liveFlames = posts.filter { $0.musicGenre == "Live Music" && $0.isFlamed }.count
        let arabeskFlames = posts.filter { $0.musicGenre == "Arabesk" && $0.isFlamed }.count
        
        return [
            ("Techno", 12 + technoFlames, .purple),
            ("Live Music", 8 + liveFlames, .blue),
            ("Arabesk", 2 + arabeskFlames, .orange)
        ].sorted { $0.1 > $1.1 }
    }
    
    func addNewPost(venueName: String, content: String, currentSong: String, rating: Int) {
        let selectedVenue = venues.first(where: { $0.name == venueName })
        let genre = selectedVenue?.musicGenre ?? "Techno"
        
        let newPost = Post(
            venueName: venueName,
            userName: "Toygu Pehlivanoglu",
            userHandle: "@toygu",
            userImage: "person.crop.circle.fill",
            timeAgo: "Now",
            content: content,
            postImageURL: nil,
            musicGenre: genre,
            currentSong: currentSong.isEmpty ? "Unknown Track" : currentSong,
            performerRating: rating,
            isFlamed: true
        )
        
        posts.insert(newPost, at: 0)
        
        if let vIndex = venues.firstIndex(where: { $0.name == venueName }) {
            venues[vIndex].flames += 1
        }
    }
    
    func deletePost(id: UUID) {
        if let index = posts.firstIndex(where: { $0.id == id }) {
            let venueName = posts[index].venueName
            posts.remove(at: index)
            
            if let vIndex = venues.firstIndex(where: { $0.name == venueName }) {
                if venues[vIndex].flames > 0 {
                    venues[vIndex].flames -= 1
                }
            }
        }
    }
    
    func toggleFollow(for handle: String) {
        if let index = otherUsers.firstIndex(where: { $0.handle == handle }) {
            otherUsers[index].isFollowed.toggle()
            if otherUsers[index].isFollowed {
                otherUsers[index].followers += 1
                followingCount += 1
            } else {
                otherUsers[index].followers -= 1
                followingCount -= 1
            }
        }
    }
    
    func boostFlame(for venueName: String) {
        if let index = venues.firstIndex(where: { $0.name == venueName }) {
            venues[index].flames += 1
        }
        if let postIndex = posts.firstIndex(where: { $0.venueName == venueName }) {
            posts[postIndex].isFlamed = true
        }
    }
    
    func togglePostFlame(for postId: UUID) {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            posts[index].isFlamed.toggle()
            let venueName = posts[index].venueName
            if let vIndex = venues.firstIndex(where: { $0.name == venueName }) {
                venues[vIndex].flames += posts[index].isFlamed ? 1 : -1
            }
        }
    }
}
