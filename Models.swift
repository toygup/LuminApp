
import SwiftUI
import MapKit

struct Venue: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let address: String
    let phoneNumber: String
    let coordinate: CLLocationCoordinate2D
    let musicGenre: String
    var flames: Int
    
    var statusColor: Color {
        if flames > 200 { return .red }
        if flames > 80 { return .purple }
        return .green
    }
    
    var statusText: String {
        if flames > 200 { return "Very Busy / High Energy" }
        if flames > 80 { return "Moderate Crowd" }
        return "Chill / Relaxed"
    }
    
    static func == (lhs: Venue, rhs: Venue) -> Bool {
        lhs.id == rhs.id
    }
}

struct Post: Identifiable {
    let id = UUID()
    let venueName: String
    let userName: String
    let userHandle: String
    let userImage: String
    let timeAgo: String
    let content: String
    let postImageURL: String?
    let musicGenre: String
    let currentSong: String
    let performerRating: Int
    var isFlamed: Bool
}
