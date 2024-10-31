//
//  ContentView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/21.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var viewModel: AuthViewModel
    @State private var showMenu = false
    @State private var tabSelection = 1
    
    var body: some View {
        NavigationStack {
            ZStack {
                TabView(selection: $tabSelection) {
                    MyFitnessView()
                        .tag(1)
                    MyClassesView()
                        .tag(2)
                    Text("Tab Content 3")
                        .tag(3)
                    ProfileView()
                        .tag(4)
                    SettingsView()
                        .tag(5)
                }
                .overlay(alignment: .bottom) {
                    CustomTabView(tabSelection: $tabSelection)
                }
                
                SideMenuView(isShowing: $showMenu)
            }
            .toolbar(showMenu ? .hidden: .visible, for: .navigationBar)
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        showMenu.toggle()
                    }, label: {
                        Image(systemName: "line.3.horizontal")
                    })
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
