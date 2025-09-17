//
//  ToDo.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import Foundation

class ToDo: Identifiable {
    var id: Int?
    var name: String?
    
    init(id: Int? = nil, name: String? = nil) {
        self.id = id
        self.name = name
    }
}
