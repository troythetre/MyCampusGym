//
//  MyPlan.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 10/30/24.
//

import SwiftUI

struct MyPlan: View {
    
    @State var goalWeight:String
    @State var weeklyFrequency:String = "3 times per week"
    @State var dailyFrequency:String
    @State var days:[Bool] = [false, false, false,
                              false, false, false, false]
    
    var body: some View {
        VStack {
            Text("My Plan").font(.largeTitle).bold()
            InputView(text: $goalWeight, title: "Goal Weight", placeholder: "100")
            InputView(text: $dailyFrequency, title: "Goal Workouts per Day", placeholder: "1")
            Picker("Frequency", selection: $weeklyFrequency) {
                Text("1 time per week")
                    .tag("1 time per week")
                ForEach(2...7, id: \.self) {i in
                    Text(String(i) + " times per week")
                        .tag(String(i) + " times per week")
                }
            }
            Spacer()
        }.padding()
    }
}

#Preview {
    MyPlan(goalWeight: "", dailyFrequency: "")
}
