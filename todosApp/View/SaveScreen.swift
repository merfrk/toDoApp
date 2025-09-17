//
//  SaveScreen.swift
//  todosApp
//
//  Created by Omer on 17.09.2025.
//

import SwiftUI

struct SaveScreen: View {
    @Environment(\.dismiss) var dismiss
    @State private var name: String = ""
    @State private var showError: Bool = false
    var viewModel = SaveScreenViewModel()
    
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
                    Task{
                        await viewModel.save(name: name)
                    }
                    dismiss()
                }

            } label: {
                Text("Save")
                    .frame(maxWidth: .infinity)
            }
            .padding(8)
            .background(.red)
            .foregroundStyle(.white)
            .cornerRadius(8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Save Screen")
    }
}

#Preview {
    SaveScreen()
}
