//
//  Model.swift
//  M2Homework6-1
//
//  Created by Oleg Konstantinov on 14.11.2025.
//

import Foundation

struct Movies {
    let category: String
    let image: String
    let name: String
    let description: [TableRow]
}

struct TableRow {
    let year: Int
    let description: String
}
