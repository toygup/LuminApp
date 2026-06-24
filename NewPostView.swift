import SwiftUI

struct NewPostView: View {
    @ObservedObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedVenueIndex = 0
    @State private var postContent = ""
    @State private var currentSong = ""
    @State private var performerRating = 2
    
    var filteredSongs: [String] {
        if currentSong.isEmpty { return [] }
        return appState.globalSongDatabase.filter { song in
            song.lowercased().contains(currentSong.lowercased()) &&
            song.lowercased() != currentSong.lowercased()
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Mekan Seçimi").foregroundColor(.purple)) {
                    Picker("Neredesin?", selection: $selectedVenueIndex) {
                        ForEach(0..<appState.venues.count, id: \.self) { index in
                            Text(appState.venues[index].name).tag(index)
                        }
                    }
                }
                
                Section(header: Text("Bir şeyler söylemek ister misin?").foregroundColor(.purple)) {
                    TextField("Ortamı özetle...", text: $postContent, axis: .vertical)
                        .lineLimit(3...5)
                }
                
                Section(header: Text("Şu An Çalan Şarkı / DJ").foregroundColor(.purple)) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Image(systemName: "music.note")
                                .foregroundColor(.blue)
                            TextField("Şarkı veya DJ adı ara...", text: $currentSong)
                        }
                        
                        if !filteredSongs.isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                ForEach(filteredSongs, id: \.self) { song in
                                    Button(action: { currentSong = song }) {
                                        HStack {
                                            Image(systemName: "music.note.list")
                                                .font(.caption2)
                                            Text(song)
                                                .font(.caption)
                                                .lineLimit(1)
                                        }
                                        .foregroundColor(.blue)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.top, 4)
                        }
                    }
                }
                
                Section(header: Text("Performans Skoru").foregroundColor(.purple)) {
                    HStack(spacing: 8) {
                        Button(action: { performerRating = 1 }) {
                            Text("Sakin")
                                .font(.footnote)
                                .bold()
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(performerRating == 1 ? Color.green : Color.white.opacity(0.05))
                                .foregroundColor(performerRating == 1 ? .black : .white)
                                .cornerRadius(8)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: { performerRating = 2 }) {
                            Text("Orta Vibe")
                                .font(.footnote)
                                .bold()
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(performerRating == 2 ? Color.purple : Color.white.opacity(0.05))
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: { performerRating = 3 }) {
                            Text("Yıkılıyor")
                                .font(.footnote)
                                .bold()
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(performerRating == 3 ? Color.red : Color.white.opacity(0.05))
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Check-in / Share")
            #if os(macOS)
            .frame(minWidth: 500, minHeight: 600)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("İptal") { dismiss() }
                        .foregroundColor(.gray)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Paylaş") {
                        let venueName = appState.venues[selectedVenueIndex].name
                        appState.addNewPost(
                            venueName: venueName,
                            content: postContent,
                            currentSong: currentSong,
                            rating: performerRating
                        )
                        dismiss()
                    }
                    .foregroundColor(.purple)
                    .disabled(postContent.isEmpty)
                }
            }
        }
    }
}
