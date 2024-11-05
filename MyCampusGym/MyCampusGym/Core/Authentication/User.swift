//
//  User.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/23.
//

import Foundation

struct User: Identifiable, Codable {
    let id: String
    let displayName: String
    let email: String
    
    var initials: String {
        let formatter = PersonNameComponentsFormatter()
        if let component = formatter.personNameComponents(from: displayName) {
            formatter.style = .abbreviated
            return formatter.string(from: component)
        }
        
        return ""
    }
}

extension User {
    static var MOCK_USER = User(id: NSUUID().uuidString, displayName: "LMU Student", email: "test@lion.lmu.edu")
}
