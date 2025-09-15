//
//  TodoModel.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import Foundation

struct TodoModel: Identifiable, Codable {
    // MARK: PROPERTIES
    let id: String
    let title: String
    let isCompleted: Bool
    
    
    // MARK: Initializer
    init(id: String = UUID().uuidString, title: String, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
    
    // MARK: Methods
    func updateCompletion() -> TodoModel {
        return TodoModel(id: id, title: title, isCompleted: !isCompleted)
    }
}
