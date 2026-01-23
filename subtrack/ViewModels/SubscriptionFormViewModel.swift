//
//  SubscriptionFormViewModel.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

@Observable
class SubscriptionFormViewModel {
    var name: String = ""
    var price: String = ""
    var dueDate: Date = Date()
    var selectedCategory: String = "Entertainment"
    var selectedColorScheme: String = "blue"
    
    // New properties
    var selectedType: SubscriptionType = .recurring
    var cycleValue: Int = 1
    var selectedCyclePeriod: CyclePeriod = .months
    var customColor: Color = .blue
    
    private var subscriptionToEdit: Subscription?
    
    // MARK: - Constants
    let categories = ["Entertainment", "Software", "Fitness", "News", "Music", "Cloud Storage", "Education", "Other"]
    let colorSchemes = ["blue", "purple", "green", "orange", "red", "pink", "teal", "Custom"]
    
    // MARK: - Initialization
    init(subscription: Subscription? = nil) {
        self.subscriptionToEdit = subscription
        if let subscription = subscription {
            self.name = subscription.name
            self.price = String(format: "%.2f", subscription.price)
            self.dueDate = subscription.dueDate
            self.selectedCategory = subscription.category
            self.selectedColorScheme = subscription.colorScheme
            self.selectedType = subscription.type
            self.cycleValue = subscription.cycleValue
            self.selectedCyclePeriod = subscription.cyclePeriod
            
            if let hex = subscription.customColorHex {
                self.customColor = Color(hex: hex)
            }
        }
    }
    
    // MARK: - Validation
    var isValid: Bool {
        !name.isEmpty && !price.isEmpty && priceValue > 0
    }
    
    var priceValue: Double {
        Double(price) ?? 0
    }
    
    var isEditing: Bool {
        subscriptionToEdit != nil
    }
    
    // MARK: - Actions
    func save(to context: ModelContext) -> Bool {
        guard isValid else { return false }
        
        let customHex = (selectedColorScheme == "Custom") ? customColor.toHex() : nil
        
        if let subscription = subscriptionToEdit {
            // Update existing
            subscription.name = name
            subscription.price = priceValue
            subscription.dueDate = dueDate
            subscription.category = selectedCategory
            subscription.colorScheme = selectedColorScheme
            subscription.type = selectedType
            subscription.cycleValue = cycleValue
            subscription.cyclePeriod = selectedCyclePeriod
            subscription.customColorHex = customHex
        } else {
            // Create new
            let subscription = Subscription(
                name: name,
                price: priceValue,
                dueDate: dueDate,
                category: selectedCategory,
                colorScheme: selectedColorScheme,
                type: selectedType,
                cycleValue: cycleValue,
                cyclePeriod: selectedCyclePeriod,
                customColorHex: customHex
            )
            context.insert(subscription)
        }
        
        do {
            try context.save()
            return true
        } catch {
            print("Error saving subscription: \(error)")
            return false
        }
    }
    
    // MARK: - Helper Methods
    func formatPrice(_ value: String) -> String {
        let filtered = value.filter { $0.isNumber || $0 == "." }
        let components = filtered.components(separatedBy: ".")
        if components.count > 2 {
            return components[0] + "." + components[1]
        }
        return filtered
    }
}
