//
//  AuthViewModel.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/23.
//

import SwiftUI
import Foundation
import Firebase
import FirebaseAuth
import Combine

class AuthViewModel: ObservableObject {
    
    var handle: AuthStateDidChangeListenerHandle?
    @Published var isLoggedIn = false
    //@Published var userSession: UserModel?
    var willChange = PassthroughSubject<AuthViewModel, Never>()
    //@Published var userSession: FirebaseAuth.User? { didSet { self.willChange.send(self) }}
    @Published var currentSessionUser: User?
    
    func listenAuthenticationState() {
        handle = Auth.auth().addStateDidChangeListener { (auth, user) in
            if let user = user {
                // if we have a user, create a new user model
                print("Got user: \(user)")
                self.currentSessionUser = User(
                    id: user.uid,
                    displayName: user.displayName ?? "",
                    email: user.email ?? ""
                )
            } else {
                self.currentSessionUser = nil
            }
        }
    }

    
    init() {
        
    }
    
    func signIn(withemail email: String, password: String) async throws {
        print("SignIn 21")
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            guard self != nil else { return }
        }
        print("SignIn 25")
        print(Auth.auth().currentUser ?? "No User")
    }
    
    func createUser(withEmail email: String, password: String, fullName: String) async throws {
        print("Create User 27")
        Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
            self.currentSessionUser = User(
                id: (authResult?.user.uid)!,
                displayName: authResult?.user.displayName ?? "",
                email: authResult?.user.email ?? ""
                )
        }
        print("Create user 31")
    }
    
    func signOut() {
        let firebaseAuth = Auth.auth()
        do {
          try firebaseAuth.signOut()
        } catch let signOutError as NSError {
          print("Error signing out: %@", signOutError)
        }

    }
    
    func deleteAccount() {
        
    }
    
    func fetchUser() async {
        
    }
}
