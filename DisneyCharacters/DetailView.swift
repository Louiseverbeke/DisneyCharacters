//
//  DetailView.swift
//  DisneyCharacters
//
//  Created by Louise Verbeke on 21/04/2026.
//

import SwiftUI

struct DetailView: View {
    @State var character: DisneyCharacter // NOT PRIVATE so you can pass data from another view
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(character.name)
                    .font(.largeTitle)
                    .bold()
                
                AsyncImage(url: URL(string: character.imageUrl ?? "questionmark.square.dashed")) { phase in
                    if let image = phase.image { // We have a valid image
                        image
                            .resizable()
                            .scaledToFit()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(radius: 16)
                        
                    } else if phase.error != nil { //we've had an error
                        Image(systemName: "questionmark.square.dashed")
                            .resizable()
                            .scaledToFit()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius:16))
                            .shadow(radius: 16)
                    } else { //use a progress view - image loading
                        ProgressView()
                            .tint(.red)
                            .scaleEffect(4)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.bottom)
                
                if !character.films.isEmpty {
                    VStack(alignment: .leading) {
                    Text("Films:")
                        .bold()
                        ForEach(character.films, id: \.self) { film in
                            Text(film)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                if !character.tvShows.isEmpty {
                    VStack(alignment: .leading) {
                    Text("TV Shows:")
                        .bold()
                        ForEach(character.tvShows, id: \.self) { tvShow in
                            Text(tvShow)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                if !character.videoGames.isEmpty {
                    VStack(alignment: .leading) {
                    Text("Video Games:")
                        .bold()
                        ForEach(character.videoGames, id: \.self) { videoGame in
                            Text(videoGame)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                if !character.parkAttractions.isEmpty {
                    VStack(alignment: .leading) {
                    Text("Parks Attractions:")
                        .bold()
                        ForEach(character.parkAttractions, id: \.self) { parkAttraction in
                            Text(parkAttraction)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                if !character.allies.isEmpty {
                    VStack(alignment: .leading) {
                    Text("Allies:")
                        .bold()
                        ForEach(character.allies, id: \.self) { ally in
                            Text(ally)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                if !character.enemies.isEmpty {
                    VStack(alignment: .leading) {
                    Text("Enemies:")
                        .bold()
                        ForEach(character.enemies, id: \.self) { enemy in
                            Text(enemy)
                                .padding(.leading)
                        }
                    }
                    .padding(.bottom)
                }
                
                
                Spacer()
            }
            .font(.title2)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
    }
    
    #Preview {
        DetailView(character:
                    DisneyCharacter(
                        name: "Swifty"
                        imageUrl: "https://developer.apple.com/assets/elements/icons/swift/swift-128x128_2x.png",
                        films: ["Swifty Musical"],
                        tvShows: ["A Swifty Cartoon", "A Very Swifty Christmas"],
                        videoGames: ["Swift Cart"],
                        parkAttractions: [
                            "Swift Mountain"
                            "Swift Cruise"
                            "It's a Swift World After All"
                        ],
                        allies: ["Our entire class"]
                        enemies: []
                    )
        )
    }
