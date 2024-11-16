//
//  BuddiesCardView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/11/14.
//

import SwiftUI

struct BuddiesCardView: View {
    var body: some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                
                ZStack {
                    Image("MyCampusGym")
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Buddy student 1, 23")
                            .font(.largeTitle)
                            .fontWeight(.semibold)
                        
                        HStack(spacing: 4) {
                            Image(systemName: "suitcase")
                            Text("Loyola Marymount Univrsity class of 25")
                        }
                    }
                    .padding(24)
                    .background(Color.red)
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                        
                }
                .frame(height: 600)
            }
        }
        .scrollIndicators(.hidden)
        
    }
}

#Preview {
    BuddiesCardView()
        .padding(.vertical, 40)
        .padding(.horizontal, 16)
}
