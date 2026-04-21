//
//  CharacterViewModel.swift
//  DisneyCharacters
//
//  Created by Louise Verbeke on 21/04/2026.
//

import Foundation

@Observable
@MainActor

class CharacterViewModel {
    struct Result: Codable {
        var info: Info
        var data: [DisneyCharacter]
    }
    
    struct Info: Codable {
        var nextPage: String?
    }
    var characters: [DisneyCharacter] = []
    var urlString = "https://api.disneyapi.dev/character"
    var isLoading = false
    
    func getData() async {
        guard urlString != "" else { return } // we must be at the last page
        guard !isLoading else { return } // makes sure we don't try to get another page until we've finished downloading the last page called
        isLoading = true
        print("🕸️ We are accessing the url \(urlString)")
        guard let url = URL(string: urlString) else {
            print("😡 ERROR: Could not create a url from the string \(urlString)")
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            do {
                let result = try JSONDecoder().decode(Result.self, from: data)
                print("😎 JSON Decoded!")
                characters += result.data // add the results to the existing characters array - needed when we get to paged JSON
                urlString = result.info.nextPage ?? "" // urlString will be "" when we've reached the last page.
                isLoading = false
            } catch {
                print("😡 JSON ERROR: Could decode JSON data from \(urlString). \(error.localizedDescription)")
                isLoading = false
            }
        } catch {
            print("😡 DATA ERROR: Could not access data from \(urlString). \(error.localizedDescription)")
            isLoading = false
        }
    }
    
    func loadNextIfNeeded(character: DisneyCharacter) async {
        guard let lastCharacter = characters.last else { return } // get the last character of the array of DOWNLOADED characters
        //if you want to check logic, it might help to print results:
        print("character in View: \(character.name), lastDownloaded: \(lastCharacter.name)") //IDs are a better way to check, in case two characters have the same name, but this will be more useful to read the output
        if character.id == lastCharacter.id { //the character I just LOADED in the List View is the SAME as the very last character that i've DOWNLOADED, so I'll need to load another page
            print("*** Time to Load Data ***")
            await getData()
        }
    }
    func loadAll() async {
        guard urlString != "" else { return } // don't load any more if there's no NextPage, i.e. when urlString == ""
        await getData() //get next page of data
        await loadAll() // call loadAll again - will stop when all pages are retrieved, when is when urlString == ""
    }
}
