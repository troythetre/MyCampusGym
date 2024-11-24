//
//  BuddiesCardView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/11/14.
//

import SwiftUI

struct BuddiesCardView: View {
    @State private var xOffset: CGFloat = 0
    @State private var degrees: Double = 0
    var body: some View {
        ZStack(alignment: .bottom) {
            Image("fitnessClass")
                .resizable()
                .scaledToFill()
                
            BuddiesInfoView()
                .padding(.horizontal)
        }
        .frame(width: cardWidth, height: cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .offset(x: xOffset)
        .rotationEffect(.degrees(degrees))
        .animation(.snappy, value: xOffset)
        .gesture(
            DragGesture()
                .onChanged({ value in
                    xOffset = value.translation.width
                    degrees = Double(value.translation.width / 25)
                }).onEnded({ value in
                    onDragEnded(value)
                })
        )
    }
}

private extension BuddiesCardView {
    func onDragEnded(_ value: _ChangedGesture<DragGesture>.Value) {
        let width = value.translation.width
        
        if abs(width) < abs(screenCutoff) {
            xOffset = 0
            degrees = 0
        }
    }
}

private extension BuddiesCardView {
    var screenCutoff: CGFloat {
        (UIScreen.main.bounds.width / 2) * 0.8
    }
    var cardWidth: CGFloat {
        UIScreen.main.bounds.width - 20
    }
    
    var cardHeight: CGFloat {
        UIScreen.main.bounds.height / 1.45
    }
}

#Preview {
    BuddiesCardView()
        .padding(.vertical, 40)
        .padding(.horizontal, 16)
}
