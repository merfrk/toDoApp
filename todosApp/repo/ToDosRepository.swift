//
//  ToDosRepository.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import Foundation
class ToDosRepository{
    let db: FMDatabase?
    init(){
        let veritabaniYolu = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        
        let hedefYol = URL(fileURLWithPath: veritabaniYolu).appendingPathComponent("todo_app.sqlite")
        db = FMDatabase(path: hedefYol.path)
    }
    func loadToDos() async throws -> [ToDo] {
        var list = [ToDo]()
        db?.open()
        
        do {
            let result = try db!.executeQuery("SELECT * FROM toDos", values: nil)
            while result.next() {
                let id = Int(result.string(forColumn: "id"))!
                let name = result.string(forColumn: "name")!
                let toDo = ToDo(id: id, name: name)
                list.append(toDo)
            }
        } catch  {
            print(error.localizedDescription)
        }
        
        db?.close()
        return list
    }
    func search(searchText: String) async throws -> [ToDo] {
        var list = [ToDo]()
        db?.open()
        
        do {
            let result = try db!.executeQuery("SELECT * FROM toDos WHERE name LIKE '%\(searchText)%'", values: nil)
            while result.next() {
                let id = Int(result.string(forColumn: "id"))!
                let name = result.string(forColumn: "name")!
                let toDo = ToDo(id: id, name: name)
                list.append(toDo)
            }
        } catch  {
            print(error.localizedDescription)
        }
        
        db?.close()
        return list
    }
    func save(name: String) async throws{
        db?.open()
        
        do {
            try db?.executeUpdate("INSERT INTO toDos (name) VALUES (?)", values: [name])
        } catch  {
            
        }
        
        db?.close()
    }
    func update(id: Int, name: String) async throws{
        db?.open()
        
        do {
            try db?.executeUpdate("UPDATE toDos SET name = ? WHERE id = ?", values: [name,id])
        } catch  {
            
        }
        
        db?.close()
    }
    func delete(id: Int) async throws{
        db?.open()
        
        do {
            try db?.executeUpdate("DELETE FROM toDos WHERE id = ?", values: [id])
        } catch  {
            
        }
        
        db?.close()
    }


}
