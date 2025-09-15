//
//  EmptyContentView.swift
//  Todo_SwiftUI
//
//  Created by Vivekanandh Rao on 15/09/25.
//

import SwiftUI

struct EmptyContentView: View {
    // MARK: PROPERTIES
    @State var animate = false
    let primaryAccentColor = Color("PrimaryAccentColor")
    let secondaryAccentColor = Color("SecondaryAccentColor")
    
    // MARK: BODY
    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                Text("There are no Items!")
                    .font(.title)
                    .fontWeight(.semibold)
                
                Text("Add your first item to get started!")
                    .padding(.bottom, 20)
                
                NavigationLink(destination: AddNewEntryView()) {
                    Text("Add Item")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(animate ? secondaryAccentColor : primaryAccentColor)
                        .cornerRadius(10)
                }
                .padding(.horizontal, animate ? 30 : 50)
                .shadow(color: animate
                        ? secondaryAccentColor.opacity(0.7)
                        : primaryAccentColor.opacity(0.7),
                        radius: animate ? 30 : 10,
                        x: 0,
                        y: animate ? 50 : 30)
                .scaleEffect(animate ? 1.1 : 1.0)
                .offset(y: animate ? -7 : 0)
            }
            .frame(width: 400)
            .multilineTextAlignment(.center)
            .padding(40)
            .onAppear {
                addAnimation()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}


extension EmptyContentView {
    private func addAnimation() {
        guard !animate else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(  Animation
                .easeInOut(duration: 2.0)
                .repeatForever()) {
                    animate.toggle()
                }
        }
    }
}


#Preview {
    NavigationStack {
        EmptyContentView()
            .navigationTitle("List")
    }
}
