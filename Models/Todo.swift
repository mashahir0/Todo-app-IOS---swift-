//
//  Todo.swift
//  Todo App
//
//  Created by Mashahir P on 28/09/25.
//

import SwiftUI

struct Todo: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}
