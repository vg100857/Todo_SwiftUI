//
//  TodoViewModel.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import Foundation

class TodoViewModel: ObservableObject {
    // MARK: PROPERTIES
    @Published var models: [TodoModel] = [] {
        didSet {
            saveModelToUserDefaults()
        }
    }
    let userDefaultsKey: String = "model_list"
    
    // MARK: Initializer
    init() {
        getModelFromUserDefaults()
    }
    
    // MARK: Methods
    func saveModelToUserDefaults() {
        if let data = try? JSONEncoder().encode(models) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
    }
    
    func getModelFromUserDefaults() {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let list = try? JSONDecoder().decode([TodoModel].self, from: data) else { return }
        self.models = list
    }
    
    func deleteTask(indexSet: IndexSet) {
        models.remove(atOffsets: indexSet)
    }
    
    func moveItem(from: IndexSet, to: Int) {
        models.move(fromOffsets: from, toOffset: to)
    }
    
    func addTask(title: String) {
        models.append(TodoModel(title: title))
    }
    
    func updateTask(model: TodoModel) {
        if let index = models.firstIndex(where: { $0.id == model.id }) {
            models[index] = model.updateCompletion()
        }
    }
}
