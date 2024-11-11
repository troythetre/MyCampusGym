//
//  ProfileService.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/11/24.
//

import SwiftUI
import Foundation
import FirebaseFirestore

struct ProfileService {
    let db = Firestore.firestore()
    
    func getProfile(uid:String, completion: @escaping (Profile) -> Void) {
        
    }
}
