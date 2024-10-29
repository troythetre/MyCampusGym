//
//  AuthViewModel.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/23.
//

import Foundation
import Firebase
import FirebaseAuth

class AuthViewModel: ObservableObject {
    @Published var userSession: FirebaseAuth.User?
    @Published var currentSession: User?
    
    init() {
        
    }
    
    func signIn(withEmail email: String, password: String) async throws {
        print("Sign in..")
    }
    
    func createUser(withEmail email: String, password: String, fullName: String) async throws {
        print("create user..")
    }
    
    func signOut() {
        
    }
    
    func deleteAccount() {
        
    }
    
    func fetchUser() async {
        
    }
}
