//
//  ProfileSettingsView.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/11/24.
//

import SwiftUI

struct ProfileSettingsView: View {
    
    @EnvironmentObject var viewModel:AuthViewModel
    
    var body: some View {
        Form {
            Section("Personal Information") {
                HStack {
                    Text("Name")
                    Spacer()
                    Text(viewModel.currentSessionUser?.displayName ?? "Harry Potter")
                        .font(.subheadline).foregroundColor(Color.gray)
                    Image(systemName: "greaterthan")
                }
                HStack {
                    Text("Email")
                    Spacer()
                    Text(viewModel.currentSessionUser?.email ?? "hpotter@hogwarts.edu")
                        .font(.subheadline).foregroundColor(Color.gray)
                    Image(systemName: "greaterthan")
                }
                HStack {
                    Text("Birthday")
                    Spacer()
                    Text(viewModel.currentSessionUser?.email ?? "hpotter@hogwarts.edu")
                        .font(.subheadline).foregroundColor(Color.gray)
                    Image(systemName: "greaterthan")
                }
            }
            
            Section("Organization") {
                HStack {
                    Text("Campus")
                    Spacer()
                    Text("Hogwarts")
                        .font(.subheadline).foregroundColor(Color.gray)
                    Image(systemName: "greaterthan")
                }
            }
        }
    }
}

#Preview {
    ProfileSettingsView().environmentObject(AuthViewModel())
}
