//
//  FacilityRowView.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/18/24.
//

import SwiftUI

struct FacilityRowView: View {
    
    var facility:Facility
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(facility.name).font(.title)
            HStack {
                Circle()
                    .fill(Color.green)
                    .frame(width: 5, height: 5)
                Text("Open")
                Text(" | ")
                Circle()
                    .fill(Color.gray)
                    .frame(width: 5, height: 5)
                Text("Occupancy Not Available")
            }.font(.subheadline)
            
        }
    }
}

#Preview {
    FacilityRowView(facility: Facility(name:"Facility Name"))
}
