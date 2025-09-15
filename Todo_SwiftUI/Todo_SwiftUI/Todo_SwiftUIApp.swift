//
//  Todo_SwiftUIApp.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import SwiftUI

@main
struct Todo_SwiftUIApp: App {
    @StateObject var viewModel = TodoViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeView()
            }
            .environmentObject(viewModel)
        }
    }
}
