//
//  ContentView.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import SwiftUI

struct MainView: View {
    @ObservedObject var viewModel = MainViewModel()
    @State private var searchText = ""
    
    init () {
        DatabaseHelper.copyDatabase()
        let appearance = UINavigationBarAppearance()
        appearance.backgroundColor = UIColor(.red)
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(.white)
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor(.white)
        ]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    var body: some View {
        NavigationStack{
            Group{
                if viewModel.toDosList.isEmpty{
                    Text("No ToDos Yet !")
                    
                }else{
                    List{
                        ForEach(viewModel.toDosList){ toDo in
                            NavigationLink(destination: UpdateScreen(toDo: toDo)){
                                Text(toDo.name!)
                                    .padding(8)
                            }
                        }
                        .onDelete(perform: delete)
                    }
                }
            }
            .navigationTitle("ToDos")
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    NavigationLink(destination: SaveScreen()){
                        Image(systemName: "plus")
                            .foregroundStyle(.white)
                    }
                }
            }
            .onAppear(){
                Task{
                    await viewModel.loadToDos()
                }
            }
            .searchable(text: $searchText,prompt: "Search ToDos")
            .onChange(of: searchText) { _, result in
                
                Task{
                    await viewModel.search(searchText: result)
                }
            }
        }
    }
    func delete(at offsets: IndexSet) {
        let toDo = viewModel.toDosList[offsets.first!]
        Task{
            await viewModel.delete(id: toDo.id!)
        }
    }
}

#Preview {
    MainView()
}
