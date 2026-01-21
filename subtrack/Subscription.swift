//
//  Subscription.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import Foundation
import SwiftData

@Model
final class Subscription {
    var name: String
    var price: Double
    var dueDate: Date
    var category: String
    var colorScheme: String
    var isActive: Bool
    
    init(name: String, price: Double, dueDate: Date, category: String = "Other", colorScheme: String = "blue", isActive: Bool = true) {
        self.name = name
        self.price = price
        self.dueDate = dueDate
        self.category = category
        self.colorScheme = colorScheme
        self.isActive = isActive
    }
    
    // Computed property for next billing date display
    var nextBillingDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: dueDate)
    }
    
    // Computed property for days until next billing
    var daysUntilBilling: Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let billing = calendar.startOfDay(for: dueDate)
        let components = calendar.dateComponents([.day], from: today, to: billing)
        return components.day ?? 0
    }
}

