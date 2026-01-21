//
//  SubscriptionViewModel.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import Foundation
import SwiftData

@Observable
class SubscriptionViewModel {
    var subscriptions: [Subscription] = []
    
    // MARK: - Computed Properties
    var totalMonthlySpend: Double {
        subscriptions.reduce(0) { $0 + $1.price }
    }
    
    var averageSubscriptionCost: Double {
        guard !subscriptions.isEmpty else { return 0 }
        return totalMonthlySpend / Double(subscriptions.count)
    }
    
    var totalYearlySpend: Double {
        totalMonthlySpend * 12
    }
    
    var activeSubscriptionsCount: Int {
        subscriptions.filter { $0.isActive }.count
    }
    
    var hasSubscriptions: Bool {
        !subscriptions.isEmpty
    }
    
    // MARK: - Actions
    func deleteSubscription(_ subscription: Subscription, from context: ModelContext) {
        context.delete(subscription)
        
        do {
            try context.save()
        } catch {
            print("Error deleting subscription: \(error)")
        }
    }
    
    func refreshSubscriptions(_ newSubscriptions: [Subscription]) {
        subscriptions = newSubscriptions
    }
    
    // MARK: - Subscription Statistics
    func subscriptionsByCategory() -> [String: [Subscription]] {
        Dictionary(grouping: subscriptions, by: { $0.category })
    }
    
    func upcomingSubscriptions(within days: Int) -> [Subscription] {
        subscriptions.filter { $0.daysUntilBilling >= 0 && $0.daysUntilBilling <= days }
    }
    
    func overdueSubscriptions() -> [Subscription] {
        subscriptions.filter { $0.daysUntilBilling < 0 }
    }
}

