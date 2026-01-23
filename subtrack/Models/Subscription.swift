//
//  Subscription.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import Foundation
import SwiftData

enum SubscriptionType: String, Codable, CaseIterable {
    case recurring = "Recurring"
    case trial = "Trial"
    case lifetime = "Lifetime"
}

enum CyclePeriod: String, Codable, CaseIterable {
    case days = "Days"
    case months = "Months"
    case years = "Years"
}

@Model
final class Subscription {
    var name: String
    var price: Double
    var dueDate: Date
    var category: String
    var colorScheme: String
    var isActive: Bool
    
    // New properties - stored as optionals for SwiftData migration compatibility
    private var _type: SubscriptionType?
    private var _cycleValue: Int?
    private var _cyclePeriod: CyclePeriod?
    var customColorHex: String?
    
    // Public accessors with defaults for nil values (migrated data)
    var type: SubscriptionType {
        get { _type ?? .recurring }
        set { _type = newValue }
    }
    
    var cycleValue: Int {
        get { _cycleValue ?? 1 }
        set { _cycleValue = newValue }
    }
    
    var cyclePeriod: CyclePeriod {
        get { _cyclePeriod ?? .months }
        set { _cyclePeriod = newValue }
    }
    
    init(name: String, 
         price: Double, 
         dueDate: Date, 
         category: String = "Other", 
         colorScheme: String = "blue", 
         isActive: Bool = true,
         type: SubscriptionType = .recurring,
         cycleValue: Int = 1,
         cyclePeriod: CyclePeriod = .months,
         customColorHex: String? = nil) {
        self.name = name
        self.price = price
        self.dueDate = dueDate
        self.category = category
        self.colorScheme = colorScheme
        self.isActive = isActive
        self._type = type
        self._cycleValue = cycleValue
        self._cyclePeriod = cyclePeriod
        self.customColorHex = customColorHex
    }
    
    // Computed property that calculates the actual next billing date based on first billing date and cycle
    var calculatedNextBillingDate: Date {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        var nextDate = calendar.startOfDay(for: dueDate) // dueDate is the first billing date
        
        // For non-recurring types, just return the original date
        guard type == .recurring else {
            return dueDate
        }
        
        // Keep adding cycles until we find a date in the future (or today)
        while nextDate < today {
            switch cyclePeriod {
            case .days:
                nextDate = calendar.date(byAdding: .day, value: cycleValue, to: nextDate) ?? nextDate
            case .months:
                nextDate = calendar.date(byAdding: .month, value: cycleValue, to: nextDate) ?? nextDate
            case .years:
                nextDate = calendar.date(byAdding: .year, value: cycleValue, to: nextDate) ?? nextDate
            }
        }
        
        return nextDate
    }
    
    // Computed property for next billing date display
    var nextBillingDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: calculatedNextBillingDate)
    }
    
    // Computed property for first billing date display
    var firstBillingDateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: dueDate)
    }
    
    // Computed property for days until next billing
    var daysUntilBilling: Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let billing = calendar.startOfDay(for: calculatedNextBillingDate)
        let components = calendar.dateComponents([.day], from: today, to: billing)
        return components.day ?? 0
    }
}

