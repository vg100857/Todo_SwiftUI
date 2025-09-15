//
//  HomeViewListRowView.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import SwiftUI

/// A single row in the Todo list showing an icon, title, and completion state.
struct HomeViewListRowView: View {
    // MARK: PROPERTIES
    let model: TodoModel
    
    // MARK: BODY
    var body: some View {
        HStack{
            Image(systemName: model.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor(model.isCompleted ? .green : .red)
            Text(model.title)
            Spacer()
        }
        .font(.title)
        .padding(.vertical, 8)
    }
}


/*
 Preview Notes:
 - Two preview windows are created: "Completed" and "Not Completed".
 - Each preview shows the row in a different state (done vs pending).
 - The `.sizeThatFitsLayout` trait ensures the preview adapts to the row’s natural size.
 */

#Preview("Completed", traits: .sizeThatFitsLayout) {
    HomeViewListRowView(model: TodoModel(title: "Hello", isCompleted: true))
}

#Preview("Not Completed", traits: .sizeThatFitsLayout) {
    HomeViewListRowView(model: TodoModel(title: "Hello", isCompleted: false))
}
