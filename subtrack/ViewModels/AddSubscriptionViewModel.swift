//
//  AddSubscriptionViewModel.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import Foundation
import SwiftData

@Observable
class AddSubscriptionViewModel {
    var name: String = ""
    var price: String = ""
    var dueDate: Date = Date()
    var selectedCategory: String = "Entertainment"
    var selectedColorScheme: String = "blue"
    
    // MARK: - Constants
    let categories = ["Entertainment", "Software", "Fitness", "News", "Music", "Cloud Storage", "Education", "Other"]
    let colorSchemes = ["blue", "purple", "green", "orange", "red", "pink", "teal"]
    
    // MARK: - Validation
    var isValid: Bool {
        !name.isEmpty && !price.isEmpty && priceValue > 0
    }
    
    var priceValue: Double {
        Double(price) ?? 0
    }
    
    // MARK: - Actions
    func addSubscription(to context: ModelContext) -> Bool {
        guard isValid else {
            return false
        }
        
        let subscription = Subscription(
            name: name,
            price: priceValue,
            dueDate: dueDate,
            category: selectedCategory,
            colorScheme: selectedColorScheme
        )
        
        context.insert(subscription)
        
        do {
            try context.save()
            return true
        } catch {
            print("Error saving subscription: \(error)")
            return false
        }
    }
    
    func reset() {
        name = ""
        price = ""
        dueDate = Date()
        selectedCategory = "Entertainment"
        selectedColorScheme = "blue"
    }
    
    // MARK: - Helper Methods
    func formatPrice(_ value: String) -> String {
        // Remove non-numeric characters except decimal point
        let filtered = value.filter { $0.isNumber || $0 == "." }
        
        // Ensure only one decimal point
        let components = filtered.components(separatedBy: ".")
        if components.count > 2 {
            return components[0] + "." + components[1]
        }
        
        return filtered
    }
}

