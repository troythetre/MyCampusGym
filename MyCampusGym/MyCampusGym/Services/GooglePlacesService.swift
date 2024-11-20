//
//  GooglePlacesService.swift
//  MyCampusGym
//
//  Created by Brandon Holmes on 11/19/24.
//

import Foundation
import SwiftUI
import GooglePlaces

struct GooglePlacesHelper {
    let apiKey:String = "AIzaSyDyoaDRrzn1eowF6SQAmPic5MVMPt9Xbzo"
    
    func fetchPlaceID(for locationName: String, completion: @escaping (String?) -> Void) {
        // Initialize the GMSPlacesClient
        let placesClient = GMSPlacesClient.shared()
        
        // Create an autocomplete filter (optional)
        let filter = GMSAutocompleteFilter()
        filter.type = .noFilter // You can set .city, .address, etc. based on the query
        
        // Call the autocomplete query
        placesClient.findAutocompletePredictions(
            fromQuery: locationName,
            filter: filter,
            sessionToken: nil
        ) { (predictions, error) in
            if let error = error {
                print("Error fetching place predictions: \(error.localizedDescription)")
                completion(nil)
                return
            }
            
            // Check if predictions are available
            guard let predictions = predictions, let firstPrediction = predictions.first else {
                print("No predictions found for \(locationName)")
                completion(nil)
                return
            }
            
            // Return the placeID of the first prediction
            completion(firstPrediction.placeID)
        }
    }
}
