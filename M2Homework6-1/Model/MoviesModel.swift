//
//  Model.swift
//  M2Homework6-1
//
//  Created by Oleg Konstantinov on 14.11.2025.
//

import Foundation

struct MovieCategory {
    let header: String
    var footer: String? = nil
    let review: [Movie]
    
    static func moviesMock() -> [MovieCategory] {
        [
            MovieCategory(header: "Comedy",  review: [
                Movie(name: "Назад в будущее", originalName: "Back to the Future", poster: "backToFuture", year: 1985, description: "Marty McFly, a 17-year-old high school student, is accidentally sent 30 years into the past in a time-traveling DeLorean invented by his close friend, the maverick scientist Doc Brown."),
                Movie(name: "1+1, Неприкасаемые", originalName: "The Intouchables", poster: "intouchables", year: 2011, description: "After he becomes a quadriplegic from a paragliding accident, an aristocrat hires a young man from the projects to be his caregiver."),
                Movie(name: "История игрушек", originalName: "Toy Story", poster: "toyStory", year: 1995, description: "A cowboy doll is profoundly jealous when a new spaceman action figure supplants him as the top toy in a boy's bedroom. When circumstances separate them from their owner, the duo have to put aside their differences to return to him.")
            ]),
            MovieCategory(header: "Top-250", footer: "As rated by regular IMDb voters.", review: [
                Movie(name: "Побег из Шоушенка", originalName: "The Shawshank Redemption", poster: "shawshank", year: 1994, description: "A banker convicted of uxoricide forms a friendship over a quarter century with a hardened convict, while maintaining his innocence and trying to remain hopeful through simple compassion."),
                Movie(name: "The Godfather", poster: "godfather", year: 1972, description: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son."),
                Movie(name: "The Dark Knight", poster: "darkNight", year: 2008, description: "When a menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman, James Gordon and Harvey Dent must work together to put an end to the madness."),
                Movie(name: "The Godfather Part II", poster: "godfather2", year: 1974, description: "The early life and career of Vito Corleone in 1920s New York City is portrayed, while his son, Michael, expands and tightens his grip on the family crime syndicate.")
                
            ])
        ]
    }
}

struct Movie {
    let name: String
    var originalName: String? = nil
    let poster: String
    let year: Int
    let description: String
}
