//
//  CatServiceTool.swift
//  Final
//
//  Created by Jeffrey Hu on 4/21/26.
//

import SwiftUI
import FoundationModels

struct CatDatabaseTool: Tool {
    let name = "searchCatDatabase"
    let description = "Searches a local database for random cat facts."


    @Generable
    struct Arguments {
        @Guide(description: "The number of facts to get", .range(1...6))
        var limit: Int
    }


    struct Fact: Codable{
        var data: [String]
    }
    
    func call(arguments: Arguments) async throws -> String {
            let url = URL(string: "https://meowfacts.herokuapp.com/?count=\(arguments.limit)")!
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let response = try JSONDecoder().decode(Fact.self, from: data)
            
            
            return response.data.joined(separator: "\n\n")
        }
}
