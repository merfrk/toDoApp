//
//  UpdateScreen.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import SwiftUI

struct UpdateScreen: View {
    @Environment(\.dismiss) var dismiss
    var toDo = ToDo()
    @State private var name = ""
    @State private var showError = false
    var viewModel = UpdateViewModel()
    
    var body: some View {
        VStack(spacing: 32){
            
            TextField("Name", text: $name)
                .padding(8)
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(.white, lineWidth: 1))
            if showError{
                Text("Name cannot be empty !")
                    .foregroundStyle(.red)
            }
            Button{
                if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty{
                    showError = true
                } else{
                    showError = false
                    if let id = toDo.id{
                        Task{
                            await viewModel.update(id: id, name: name)
                        }
                    }
                    dismiss()
                }

            } label: {
                Text("Update")
                    .frame(maxWidth: .infinity)
            }
            .padding(8)
            .background(.red)
            .foregroundStyle(.white)
            .cornerRadius(8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Update Screen")
        .onAppear(){
            if let n = toDo.name{
                name = n
            }
        }
    }
}

#Preview {
    UpdateScreen()
}
