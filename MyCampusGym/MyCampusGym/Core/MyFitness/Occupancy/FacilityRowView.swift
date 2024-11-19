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
                Text("STATUS: static")
                Text("OCCUPANCY: Not Available")
            }.font(.subheadline)
        }
    }
}

#Preview {
    FacilityRowView(facility: Facility(name:"Facility Name"))
}
