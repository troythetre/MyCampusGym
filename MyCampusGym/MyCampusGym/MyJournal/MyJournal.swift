//
//  MyJournal.swift
//  MyCampusGym
//
//  Created by Anthony Mendizabal on 10/31/24.
//

import SwiftUI

class Journal: ObservableObject {
    @Published var workouts: [Workout] = []
    
    func addWorkout(_ workout: Workout) {
        workouts.append(workout)
    }
}

struct MyJournalView: View {
    @EnvironmentObject var journal: Journal
    @State private var showingNewWorkout = false
    
    var body: some View {
        NavigationView {
            List(journal.workouts) { workout in
                NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                    VStack(alignment: .leading) {
                        Text("Workout on \(workout.startTime.formatted())").font(.headline)
                        Text("Exercises: \(workout.exercises.count)")
                    }
                }
            }
            .navigationTitle("My Journal")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("New Workout") {
                        showingNewWorkout = true
                    }
                }
            }
            .sheet(isPresented: $showingNewWorkout) {
                WorkoutView()
                    .environmentObject(journal)
            }
        }
    }
}

struct MyJournalView_Previews: PreviewProvider {
    static var previews: some View {
        let sampleJournal = Journal()
        
        // Populate the journal with sample workouts for preview
        sampleJournal.workouts = [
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
                startTime: Date().addingTimeInterval(-86400), // Yesterday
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
        
        return MyJournalView()
            .environmentObject(sampleJournal) // Pass the sample journal to the view
    }
}
