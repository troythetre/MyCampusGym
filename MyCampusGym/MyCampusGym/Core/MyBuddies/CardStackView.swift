//
//  CardStackView.swift
//  MyCampusGym
//
//  Created by Troy Wu on 2024/11/24.
//

import SwiftUI

struct CardStackView: View {
    var body: some View {
        ZStack {
            ForEach(0 ..< 10) { card in
                BuddiesCardView()
            }
        }
    }
}

#Preview {
    CardStackView()
}
