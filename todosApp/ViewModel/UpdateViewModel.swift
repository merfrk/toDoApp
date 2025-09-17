//
//  UpdateViewModel.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import Foundation

@MainActor
class UpdateViewModel {
    private let repository = ToDosRepository()
    
    func update(id: Int, name: String) async{
        do {
            try await repository.update(id: id, name: name)
        } catch  {
            
        }
    }
}
