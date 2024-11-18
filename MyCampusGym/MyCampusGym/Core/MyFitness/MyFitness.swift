//
//  MyFitness.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 10/31/24.
//

import SwiftUI

struct MyFitness: View {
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
                    OccupancyView()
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
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
        }
    }
}

#Preview {
    MyFitness()
}
