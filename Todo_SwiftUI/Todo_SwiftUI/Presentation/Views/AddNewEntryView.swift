//
//  AddNewEntryView.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import SwiftUI

struct AddNewEntryView: View {
    // MARK: PROPERTIES
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var viewModel: TodoViewModel
    @State private var taskText = ""
    @State var alertTitle = ""
    @State var showAlert = false
    
    // MARK: BODY
    var body: some View {
        ScrollView {
            VStack {
                TextField("Enter your task here...", text: $taskText)
                    .frame(height: 55)
                    .padding(.horizontal)
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                
                Button(action: addTask) {
                    Text("Add".uppercased())
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color.accentColor)
                        .cornerRadius(10)
                }
            }
            .padding(14)
        }
        .navigationTitle("Add new Task 🖊️")
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertTitle))
        }
    }
}

extension AddNewEntryView {
    private func addTask() {
        if validateTaskText() {
            viewModel.addTask(title: taskText)
            presentationMode.wrappedValue.dismiss()
        }
    }
    
    private func validateTaskText() -> Bool {
        if taskText.count < 3 {
            alertTitle = "Task should be atleast 3 characters long."
            showAlert = true
            return false
        }
        return true
    }
}


/*
 Preview Notes:
 - Two preview windows are created: "Dark Mode" and "Light Mode".
 - Each preview shows the AddNewEntryView in a different color scheme.
 - Using `NavigationStack` ensures the navigation title is displayed.
 - `.preferredColorScheme` is applied so you can visually test dark vs light appearance.
*/

#Preview("light Mode") {
    NavigationStack {
        AddNewEntryView().environmentObject(TodoViewModel())
            .preferredColorScheme(.light)
    }
}

#Preview("Dark Mode") {
    NavigationStack {
        AddNewEntryView().environmentObject(TodoViewModel())
            .preferredColorScheme(.dark)
    }
}
