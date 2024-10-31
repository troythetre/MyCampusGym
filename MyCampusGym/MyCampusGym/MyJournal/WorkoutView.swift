//
//  WorkoutView.swift
//  MyCampusGym
//
//  Created by Anthony Mendizabal on 10/31/24.
//

import SwiftUI

struct WorkoutView: View {
    @EnvironmentObject var journal: Journal
    @State private var workout = Workout(startTime: Date(), endTime: Date(), exercises: [], breakfast: "", lunch: "", dinner: "", snacks: "")
    @State private var isAddingExercise = false

    var body: some View {
        Form {
            Section(header: Text("Workout Details")) {
                DatePicker("Start Time", selection: $workout.startTime, displayedComponents: .hourAndMinute)
                DatePicker("End Time", selection: $workout.endTime, displayedComponents: .hourAndMinute)
            }

            Section(header: Text("Nutrition (Optional)")) {
                TextField("Breakfast", text: $workout.breakfast)
                TextField("Lunch", text: $workout.lunch)
                TextField("Dinner", text: $workout.dinner)
                TextField("Snacks", text: $workout.snacks)
            }

            Section(header: Text("Exercises")) {
                ForEach(workout.exercises) { exercise in
                    VStack(alignment: .leading) {
                        Text(exercise.name).font(.headline)
                        Text("Sets: \(exercise.sets), Reps: \(exercise.reps), Weight: \(exercise.weight) lbs")
                    }
                }
                
                Button("Add Exercise") {
                    isAddingExercise = true
                }
            }
        }
        .navigationTitle("Record Workout")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    journal.addWorkout(workout)
                    // Optionally, you can clear the workout after saving
                    workout = Workout(startTime: Date(), endTime: Date(), exercises: [], breakfast: "", lunch: "", dinner: "", snacks: "")
                }
            }
        }
        .sheet(isPresented: $isAddingExercise) {
            AddExerciseView(workout: $workout)
        }
    }
}

struct WorkoutView_Previews: PreviewProvider {
    static var previews: some View {
        let sampleJournal = Journal()
        return NavigationView {
            WorkoutView()
                .environmentObject(sampleJournal)
        }
    }
}

