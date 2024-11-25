//
//  FeedPostService.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/24/24.
//

import Foundation
import SwiftUI
import FirebaseFirestore

class FeedPostService {
    
    let db = Firestore.firestore()
    
    let fs = FirestoreService()
    
    func getFeedPosts(campusId:String, completion: @escaping ([FeedPost]) -> Void) {
        
        print("fps gfp campusId: " + campusId)
        
        db.collection("feedPosts")
            .whereField("campusId", isEqualTo: campusId)
            .order(by: "postTime", descending: true)
            .getDocuments(source: .server) { (snapshot, error) in
                if let error = error {
                    print("Error getting documents fps22: \(error)")
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    print("No documents found fps27")
                    return
                }
                
                print("Documents retrieved fps34. Document count: \(snapshot!.documents.count)")
                
                let feedPosts: [FeedPost] = documents.compactMap { (feedPost) -> FeedPost? in
                    let data = feedPost.data()
                    
                    return FeedPost(
                        authorProfileId: data["authorProfileId"] as! String,
                        campusId: data["campusId"] as! String,
                        campusName: data["campusName"] as! String,
                        content: data["content"] as! String,
                        headline: data["headline"] as! String,
                        id: feedPost.documentID,
                        postDate: self.fs.stringToDate(date: data["postDate"] as? String ?? ""),
                        postTime: data["postTime"] as! String
                    )
                }
                completion(feedPosts)
            }
    }

}
