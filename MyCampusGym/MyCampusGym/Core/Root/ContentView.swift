//
//  ContentView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/21.
//

import SwiftUI

struct ContentView: View {

    @State private var showMenu = false
    @State private var tabSelection = 1
    @EnvironmentObject var viewModel: AuthViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                Divider().foregroundColor(.gray)
                
                TabView() {
                    MyFitness().tabItem {
                        VStack {
                            Image(systemName: "dumbbell")
                            Text("My Fitness")
                        }
                    }
                    MyPlan().tabItem {
                        VStack {
                            Image(systemName: "figure.strengthtraining.traditional")
                            Text("My Plan")
                        }
                    }
                    MyHealthView().tabItem {
                        VStack {
                            Image(systemName: "heart.fill")
                            Text("My Health")
                        }
                    }
                    MyMentor().tabItem {
                        Image(systemName: "person.2.fill")
                        VStack {
                            Text("My Mentor")
                        }
                    }
                    SettingsView().tabItem {
                        VStack {
                            Image(systemName: "book.fill")
                            Text("MyFeed")
                        }
                    }
                }
                
                SideMenuView(isShowing: $showMenu).environmentObject(viewModel)
            }
            //.toolbar(showMenu ? .hidden: .visible, for: .navigationBar)
            //.navigationTitle("Home")
            //.navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        showMenu.toggle()
                    }, label: {
                        Image(systemName: "line.3.horizontal")
                    })
                }
            }
        }
    }
}

#Preview {
    ContentView().environmentObject(AuthViewModel())
}
