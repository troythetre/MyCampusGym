//
//  SettingsView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/30.
//

import SwiftUI

struct MyFeed: View {
    var body: some View {
        ZStack {
            Color("BG")
                .ignoresSafeArea()
            ScrollView {
                VStack {
                    FeedProfileView()
                        .padding()
                    StoryView()
                        .padding()
                    HStack {
                        Text("Follow By You")
                            .fontWeight(.bold)
                            .padding(.horizontal, 20)
                            .font(.title2)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                        
                        Text("View More")
                            .fontWeight(.regular)
                            .padding(.leading, 80)
                            .font(.title3)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 40)
                            .foregroundStyle(.gray)
                    }
                    .padding(.top, -22)
                    VStack {
                        ZStack {
                            Image("MyCampusGym")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .cornerRadius(22)
                                .frame(width: 400, height: 450)
                                .padding(.top, 50)
                            VStack {
                                
                            }
                            .padding(100)
                            .frame(width: 340, height: 150)
                            .background(.ultraThinMaterial)
                            .cornerRadius(22)
                            .offset(x: 0, y: 160)
                            VStack {
                                Text("@User_")
                                    .font(.system(size: 20))
                                    .fontWeight(.bold)
                                    .offset(x: -99, y: 150)
                                
                                Text("Here's my diet for bulk phase")
                                    .font(.system(size: 15))
                                    .fontWeight(.bold)
                                    .offset(x: -55, y: 160)
                            }
                        }
                        
                        ZStack {
                            Image("MyCampusGym")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .cornerRadius(22)
                                .frame(width: 400, height: 450)
                                .padding(.top, 50)
                            VStack {
                                
                            }
                            .padding(100)
                            .frame(width: 340, height: 150)
                            .background(.ultraThinMaterial)
                            .cornerRadius(22)
                            .offset(x: 0, y: 160)
                            VStack {
                                Text("@User_")
                                    .font(.system(size: 20))
                                    .fontWeight(.bold)
                                    .offset(x: -99, y: 150)
                                
                                Text("Here's my diet for bulk phase")
                                    .font(.system(size: 15))
                                    .fontWeight(.bold)
                                    .offset(x: -55, y: 160)
                            }
                        }
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    MyFeed()
}

@ViewBuilder
func FeedProfileView() -> some View {
    HStack {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Button(action: {
                    
                }, label: {
                    Image("MyCampusGym")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 70, height: 70)
                        .clipShape(Circle())
                })
                Text("User")
                    .font(.system(size: 30))
                    .fontWeight(.bold)
            }
        }
        VStack {
            Text("@_user")
                .font(.system(size: 15))
                .fontWeight(.light)
                .foregroundStyle(.gray)
                .offset(x: -75, y: 33)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        Image(systemName: "bell.badge.fill")
            .font(.system(size: 33))
            .foregroundColor(Color.secondary
                .opacity(0.7))
    }
}

func StoryView() -> some View {
    VStack {
        ScrollView (.horizontal, showsIndicators: false, content: {
            HStack(spacing: 15) {
                ForEach(1...6, id: \.self) { index in
                    Image("MyCampusGym") //"s\(index)"
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 70, height: 70)
                        .clipShape(Circle())
                }
            }
        })
    }
}
