//
//  ProfileView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/21.
//

import SwiftUI

struct ProfileView: View {
    
    @EnvironmentObject var viewModel:AuthViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            
            List {
                Section {
                    HStack {
                        Text(viewModel.currentSessionUser?.initials ?? "T")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .frame(width: 72, height: 72)
                            .background(Color(.systemGray3))
                            .clipShape(Circle())
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(viewModel.currentSessionUser?.displayName ?? "Test User")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding(.top, 4)
                            
                            Text(viewModel.currentSessionUser?.email ?? "name@domain.edu")
                                .font(.footnote)
                                .foregroundColor(.gray)
                        }
                    }
                }
                
                Section("General") {
                    HStack {
                        ProfileViewRow(imageName: "gear",
                                       title: "Version",
                                       tintColor: Color(.systemGray))
                        
                        Spacer()
                        
                        Text("1.0.0")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }
                }
                
                Section("Account") {
                    Button {
                        print("Sign out..")
                        viewModel.signOut()
                        print("Signed Out")
                    } label: {
                        ProfileViewRow(imageName: "arrow.left.circle.fill",
                                       title: "Sign Out",
                                       tintColor: .red)
                    }
                    
                    Button {
                        print("Delete account..")
                    } label: {
                        ProfileViewRow(imageName: "xmark.circle.fill",
                                       title: "Delete Account",
                                       tintColor: .red)
                    }
                }
            }
            
            VStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "lessthan").foregroundColor(.blue)
                            Text("Back")
                        }
                    }.padding(.leading)
                    Spacer()
                }
                Spacer()
            }
        }
    }
}

#Preview {
    ProfileView().environmentObject(AuthViewModel())
}
