//
//  MyFitness.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 10/31/24.
//

import SwiftUI

struct MyFitness: View {
    
    @EnvironmentObject var viewModel: AuthViewModel
    var profileService = ProfileService()
    @State var profile:Profile = Profile(campusName:"Test Campus")
    
    var body: some View {
        NavigationView() {
            VStack {
                NavigationLink {
                    MyClassesView()
                } label: {
                    Text("Classes")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.blue, lineWidth: 5)
                        )
                }
                NavigationLink {
                    OccupancyView(profile: profile)
                } label: {
                    Text("Occupancy & Hours\n(Coming Soon)")
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.blue, lineWidth: 5)
                        )
                }
            }
            .onAppear() {
                profileService.getProfile(uid: viewModel.currentSessionUser?.id ?? "") { p in
                    profile = p
                    print("profile = " + profile.id)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
        }
    }
}

#Preview {
    MyFitness(profile:Profile())
}
