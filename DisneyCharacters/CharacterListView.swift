//
//  CharacterListView.swift
//  DisneyCharacters
//
//  Created by Louise Verbeke on 13/04/2026.
//

import SwiftUI
import AVFAudio

struct CharacterListView: View {
    @State private var characterVM = CharacterViewModel()
    @State private var audioPlayer: AVAudioPlayer!
    
    var body: some View {
        NavigationStack {
            ZStack {
                List(characterVM.characters) { character in
                    
                    NavigationLink {
                        DetailView(character: character)
                    } label: {
                        VStack(Alignment: .leading) {
                            Text(character.name)
                                .font(.title2)
                            Text(movieOrTVShow(character: character))
                                .font(.title3)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .task{
                        await characterVM.loadNextIfNeeded(character: character)
                    }
                }
                .listStyle(.plain)
                .navigationTitle("Disney Characters:")
                
                if characterVM.isLoading {
                    ProgressView()
                        .tint(.red)
                        .scaleEffect(4)
                }
            }
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    Button("Load All", systemImage: "tray.and.arrow.down.fill") {
                        Task {
                            await characterVM.loadAll()
                        }
                    }
                    HStack {
                        Spacer()
                        Text("\(characterVM.characters.count) characters returned")
                        Spacer()
                    }
                }
            }
        }
        .task {
            await characterVM.getData()
        }
        .onAppear {
            playSound(soundName: "magic_wand")
        }
    }
    func movieOrTVShow(character: DisneyCharacter) -> String {
        return character.films.first ?? character.tvShows.first ?? ""
    }
    func playSound(soundName: String) {
        if audioPlayer == nil && audioPlayer.isPlaying {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("😡 Could \(error.localizedDescription) creating audioPlayer")
        }
    }
}

#Preview {
    CharacterListView()
}
