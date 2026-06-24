import SwiftUI
import MapKit

struct ExploreView: View {
    @EnvironmentObject var appState: AppState
    @State private var searchText = ""
    @State private var position: MapCameraPosition = .automatic
    @StateObject private var locationManager = LocationManager()
    @State private var selectedVenue: Venue? = nil
    
    @State private var selectedVenueType = "Hepsi"
    @State private var selectedMusicGenre = "Hepsi"
    
    let venueTypes = ["Hepsi", "Meyhane", "Gece Kulübü", "Bar/Pub", "Lounge"]
    let musicGenres = ["Hepsi", "Pop", "Rap", "Arabesk", "Techno", "Canlı Müzik"]
    
    var filteredVenues: [Venue] {
        appState.venues.filter { venue in
            if selectedMusicGenre != "Hepsi" && venue.musicGenre != selectedMusicGenre {
                return false
            }
            
            if selectedVenueType != "Hepsi" {
                let nameLower = venue.name.lowercased()
                switch selectedVenueType {
                case "Meyhane":
                    if !nameLower.contains("meyhane") { return false }
                case "Gece Kulübü":
                    if !nameLower.contains("club") && !nameLower.contains("phönix") { return false }
                case "Bar/Pub":
                    if !nameLower.contains("pub") && !nameLower.contains("xl") { return false }
                case "Lounge":
                    if !nameLower.contains("lucca") { return false }
                default:
                    break
                }
            }
            
            if !searchText.isEmpty && !venue.name.lowercased().contains(searchText.lowercased()) {
                return false
            }
            return true
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.purple)
                        TextField("Mekan adi ara...", text: $searchText)
                            .foregroundColor(.white)
                        if !searchText.isEmpty {
                            Button(action: { searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(12)
                    
                    HStack(spacing: 8) {
                        Menu {
                            Picker("Mekan Türü", selection: $selectedVenueType) {
                                ForEach(venueTypes, id: \.self) { type in
                                    Text(type).tag(type)
                                }
                            }
                        } label: {
                            HStack {
                                Image(systemName: "building.2.fill")
                                Text(selectedVenueType == "Hepsi" ? "Mekan Türü" : selectedVenueType)
                            }
                            .font(.footnote)
                            .bold()
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedVenueType == "Hepsi" ? Color.purple.opacity(0.2) : Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                        }
                        
                        Menu {
                            Picker("Müzik Türü", selection: $selectedMusicGenre) {
                                ForEach(musicGenres, id: \.self) { genre in
                                    Text(genre).tag(genre)
                                }
                            }
                        } label: {
                            HStack {
                                Image(systemName: "music.note")
                                Text(selectedMusicGenre == "Hepsi" ? "Müzik Türü" : selectedMusicGenre)
                            }
                            .font(.footnote)
                            .bold()
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedMusicGenre == "Hepsi" ? Color.blue.opacity(0.2) : Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                        }
                        Spacer()
                    }
                }
                .padding()
                .background(Color.black)
                
                Map(position: $position, interactionModes: .all) {
                    UserAnnotation()
                    
                    ForEach(filteredVenues) { venue in
                        Annotation(venue.name, coordinate: venue.coordinate) {
                            Button(action: {
                                selectedVenue = venue
                            }) {
                                Image(systemName: "flame.fill")
                                    .font(.title3)
                                    .foregroundColor(.white)
                                    .padding(10)
                                    .background(venue.statusColor)
                                    .clipShape(Circle())
                                    .shadow(radius: 4)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Keşfet")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .sheet(item: $selectedVenue) { venue in
                RealVenueDetailView(venue: venue, appState: appState)
                    .presentationDetents([.medium])
            }
        }
    }
}

struct RealVenueDetailView: View {
    let venue: Venue
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    
    var currentVenue: Venue {
        appState.venues.first(where: { $0.id == venue.id }) ?? venue
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(currentVenue.name)
                        .font(.title2)
                        .bold()
                    Text(currentVenue.address)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title)
                        .foregroundColor(.gray.opacity(0.6))
                }
            }
            
            Divider()
            
            HStack {
                Image(systemName: "music.note")
                    .foregroundColor(.purple)
                Text(currentVenue.musicGenre)
                    .font(.headline)
                    .foregroundColor(.purple)
            }
            
            HStack {
                Image(systemName: "flame.fill")
                    .foregroundColor(currentVenue.statusColor)
                Text("\(currentVenue.statusText) (\(currentVenue.flames) Flames)")
                    .bold()
                    .foregroundColor(currentVenue.statusColor)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(currentVenue.statusColor.opacity(0.1))
            .cornerRadius(12)
            
            Button(action: {
                appState.boostFlame(for: currentVenue.name)
            }) {
                HStack {
                    Image(systemName: "flame.fill")
                    Text("Boost Venue Energy (+1 Flame)")
                }
                .bold()
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            
            Spacer()
        }
        .padding(24)
        .background(Color.black)
    }
}
