//
//  TodoRaw.swift
//  Todo App
//
//  Created by Mashahir P on 28/09/25.
//

import SwiftUI

struct TodoRow: View {
    var todo: Todo
    var toggleAction: () -> Void
    
    var body: some View {
        HStack {
            Button(action: toggleAction) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(todo.isCompleted ? .green : .gray)
            }
            Text(todo.title)
                .strikethrough(todo.isCompleted)
                .foregroundColor(todo.isCompleted ? .gray : .primary)
            Spacer()
        }
        .padding(.vertical, 4)
    }
}
