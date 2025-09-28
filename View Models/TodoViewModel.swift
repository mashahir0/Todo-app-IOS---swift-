//
//  TodoViewModel.swift
//  Todo App
//
//  Created by Mashahir P on 28/09/25.
//

import SwiftUI
import Combine

class TodoViewModel: ObservableObject {
    @Published var todos: [Todo] = []
    
    func addTodo(title: String) {
        let newTodo = Todo(title: title)
        todos.append(newTodo)
    }
    
    func toggleCompletion(todo: Todo) {
        if let index = todos.firstIndex(of: todo) {
            todos[index].isCompleted.toggle()
        }
    }
    
    func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }
}
