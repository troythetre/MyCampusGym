//
//  Profile.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/11/24.
//

import SwiftUI
import Foundation
import Firebase
import FirebaseAuth
import Combine

struct Profile: Identifiable, Codable {
    var id: String
    var birthday: Date
    var campusName: String
    var campusId: String
    var uid: String
    
}
