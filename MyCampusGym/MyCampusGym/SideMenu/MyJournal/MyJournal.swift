//
//  MyJournal.swift
//  MyCampusGym
//
//  Created by Anthony Mendizabal on 10/31/24.
//

import SwiftUI

struct MyJournalView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @State var workouts: [Workout] = [Workout]()
    @State private var showingNewWorkout = false
    @State var journalService:JournalService = JournalService()
    
    var body: some View {
        NavigationView {
            List{
                Button("Add New Workout") {
                    showingNewWorkout = true
                }
                if(workouts.count > 0) {
                    ForEach(workouts) { workout in
                        
                        NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                            VStack(alignment: .leading) {
                                Text("Workout on \(workout.startTime.formatted())").font(.headline)
                                Text("Exercises: \(workout.exercises.count)")
                            }
                        }
                    }
                }
            }
            //.navigationTitle("My Journal")
            .sheet(isPresented: $showingNewWorkout) {
                WorkoutView(workouts: $workouts, showingNewWorkout: $showingNewWorkout, journalService: $journalService).environmentObject(viewModel)
            }.onAppear {
                journalService.getWorkouts(uid: viewModel.currentSessionUser?.id ?? "hbvFjTdD7QSs6d8qbBDKc4j7tYb2") { w in
                    if !w.isEmpty {
                        workouts = w
                    }
                }
            }
        }
    }
}

struct MyJournalView_Previews: PreviewProvider {
    let workouts = [
        Workout(
            startTime: Date(),
            endTime: Date(),
            exercises: [
                Exercise(name: "Push-ups", sets: 3, reps: 15, weight: "0"),
                Exercise(name: "Squats", sets: 4, reps: 12, weight: "100")
            ],
            breakfast: "Oatmeal and eggs",
            lunch: "Salad with chicken",
            dinner: "Grilled salmon",
            snacks: "Protein bar"
        ),
        Workout(
            startTime: Date().addingTimeInterval(-86400),
            endTime: Date().addingTimeInterval(-86000),
            exercises: [
                Exercise(name: "Pull-ups", sets: 4, reps: 10, weight: "0"),
                Exercise(name: "Bench Press", sets: 3, reps: 8, weight: "120")
            ],
            breakfast: "Smoothie",
            lunch: "Grilled chicken wrap",
            dinner: "Steak and veggies",
            snacks: "Yogurt and fruit"
        )
    ]
    
    static var previews: some View {
        MyJournalView()
            .environmentObject(AuthViewModel())
    }
}
