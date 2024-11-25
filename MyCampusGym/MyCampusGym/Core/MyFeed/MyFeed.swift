//
//  SettingsView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/30.
//

import SwiftUI

struct MyFeed: View {

    @State var feedPosts:[FeedPost] = [FeedPost]()
    var ps:ProfileService = ProfileService()
    var fps:FeedPostService = FeedPostService()
    @EnvironmentObject var viewModel:AuthViewModel
    
    var body: some View {
        VStack {
            FeedHeaderView(posts: $feedPosts)
                .environmentObject(viewModel)
                .padding()
            
            FeedPostsView()
            
            HStack {
                Text("Followed By You")
                    .fontWeight(.bold)
                    .font(.title2)
                
                Spacer()
                
                Text("View More")
                    .fontWeight(.regular)
                    .font(.title3)
                    .foregroundStyle(.gray)
            }
            .padding()
            
            
            ScrollView {
                VStack {
                    ForEach(feedPosts) {post in
                        FeedPostView(feedPost: post)
                    }
                }.onAppear {
                    ps.getProfile(uid: viewModel.currentSessionUser?.id ?? "") { p in
                        print("Print returned profile")
                        print(p)
                        fps.getFeedPosts(campusId: p.campusId) { fp in
                            feedPosts = fp
                        }
                    }
                }
            }
            
            Spacer()
        }
    }
}

#Preview {
    MyFeed()
}
