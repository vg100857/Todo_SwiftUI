//
//  HomeView.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import SwiftUI

struct HomeView: View {
    // MARK: PROPERTIES
    @EnvironmentObject var viewModel: TodoViewModel
    
    // MARK: BODY
    var body: some View {
        ZStack {
            if viewModel.models.isEmpty {
                EmptyContentView()
                    .transition(.opacity.animation(.easeIn))
                
            } else {
                showTodoListView()
            }
        }
        .navigationTitle("Todo List")
        .navigationBarItems(
            leading: EditButton(),
            trailing:
                NavigationLink("Add", destination: AddNewEntryView())
        )
    }
}

extension HomeView {
    private func showTodoListView() -> some View {
        List {
            ForEach(viewModel.models) { model in
                HomeViewListRowView(model: model)
                    .onTapGesture {
                        withAnimation(.linear) {
                            viewModel.updateTask(model: model)
                        }
                    }
            }
            .onDelete(perform: viewModel.deleteTask)
            .onMove(perform: viewModel.moveItem)
        }
        .listStyle(.plain)
    }
}


#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(TodoViewModel())
}
