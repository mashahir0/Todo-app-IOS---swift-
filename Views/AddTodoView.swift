//
//  AddTodoView.swift
//  Todo App
//
//  Created by Mashahir P on 28/09/25.
//

import SwiftUI
import Combine

struct AddTodoView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: TodoViewModel
    @State private var title = ""
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter todo", text: $title)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button(action: {
                if !title.isEmpty {
                    viewModel.addTodo(title: title)
                    dismiss()
                }
            }) {
                Text("Add Todo")
                    .font(.headline)
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
            
            Spacer()
        }
        .navigationTitle("Add Todo")
    }
}
