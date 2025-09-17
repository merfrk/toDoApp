//
//  MainViewModel.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import Foundation
@MainActor
class MainViewModel: ObservableObject{
    private let repository = ToDosRepository()
    @Published var toDosList = [ToDo]()
    
    func loadToDos() async{
        do {
           toDosList = try await repository.loadToDos()
        } catch  {
            toDosList = [ToDo]()
        }
    }
    func search(searchText: String)async{
        do {
            toDosList = try await repository.search(searchText: searchText)
        } catch  {
            toDosList = [ToDo]()
        }
    }
    
    func delete(id: Int) async {
        do {
            try await repository.delete(id: id)
            await loadToDos()
        } catch {
            
        }
    }

}
