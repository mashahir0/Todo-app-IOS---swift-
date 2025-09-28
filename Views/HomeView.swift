//
//  HomeView.swift
//  Todo App
//
//  Created by Mashahir P on 28/09/25.
//

import SwiftUI
import Combine

struct HomeView: View {
    @StateObject private var viewModel = TodoViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.todos) { todo in
                    TodoRow(todo: todo) {
                        viewModel.toggleCompletion(todo: todo)
                    }
                }
                .onDelete(perform: viewModel.deleteTodo)
            }
            .navigationTitle("My Todos")
            .toolbar {
                NavigationLink(destination: AddTodoView(viewModel: viewModel)) {
                    Image(systemName: "plus")
                }
            }
        }
    }
}


#Preview {
    HomeView()
}


