//
//  FeedPostView.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/24/24.
//

import SwiftUI

struct FeedPostView: View {
    
    var feedPost:FeedPost
    
    var body: some View {
        
        ZStack {
            
            VStack {}
            .padding(100)
            .frame(width: 340, height: 150)
            .background(.ultraThinMaterial)
            .cornerRadius(22)
            VStack {
                Text(feedPost.headline)
                    .font(.system(size: 20))
                    .fontWeight(.bold)
                
                Text((feedPost.postDate?.formatted(date: .numeric, time: .omitted))!)
                    .font(.system(size: 15))
                    .fontWeight(.bold)
            }
        }
    }
}

#Preview {
    FeedPostView(feedPost: FeedPost())
}
