//
//  SideMenuView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/10/28.
//

import SwiftUI

struct SideMenuView: View {
    @Binding var isShowing: Bool
    @State private var selectedOption: SideMenuOptionModel?
    @EnvironmentObject var viewModel: AuthViewModel
    
    var body: some View {
        ZStack {
            if isShowing {
                Rectangle()
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {isShowing.toggle()}
                
                HStack {
                    VStack(alignment: .leading) {
                        SideMenuHeaderView()
                        
                        NavigationLink {
                            ProfileView()
                                .environmentObject(viewModel)
                                .navigationBarBackButtonHidden(true)
                        } label: {
                            HStack {
                                Image(systemName: "person")
                                    .imageScale(.small)
                                
                                Text("Profile")
                                    .font(.subheadline)
                                
                                Spacer()
                            }
                            .padding(.leading)
                            .foregroundStyle(.black)
                            .frame(width: 216, height: 44)
                            .background(.clear)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        
                        ForEach(SideMenuOptionModel.allCases) { option in
                            Button(action: {
                                selectedOption = option
                            }, label: {
                                SideMenuRowView(option: option, selectedOption: $selectedOption)
                            })
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .frame(width: 270, alignment: .leading)
                    .background(.white)
                    
                    Spacer()
                }
            }
        }
        .transition(.move(edge: .leading))
        .animation(.easeInOut, value: isShowing)
    }
}

#Preview {
    SideMenuView(isShowing: .constant(true)).environmentObject(AuthViewModel())
}
