//
//  OccupancyView.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/16/24.
//

import SwiftUI

struct OccupancyView: View {
    
    @State var profile:Profile
    let facilityService = FacilityService()
    @State var facilities:[Facility] = [Facility]()
    
    var body: some View {
        List {
            if(facilities.count > 0) {
                ForEach(facilities) { facility in
                    FacilityRowView(facility:facility)
                }
            } else {
                Text("No Facilities Found for\n\(profile.campusName)")
                    .multilineTextAlignment(.center)
            }
        }.onAppear() {
            facilityService.getFacilities(campusId: profile.campusId) { f in
                print("Query complete.")
                facilities = f
                print("Facilities: ")
                print(facilities)
            }
        }
    }
}

#Preview {
    OccupancyView(profile:Profile())
}
