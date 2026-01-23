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
    // MARK: - Calculations
    func totalMonthlySpend(for subscriptions: [Subscription]) -> Double {
        subscriptions.reduce(0) { total, subscription in
            guard subscription.isActive else { return total }
            
            switch subscription.type {
            case .lifetime, .trial:
                return total
            case .recurring:
                var monthlyPrice: Double = 0
                switch subscription.cyclePeriod {
                case .days:
                    monthlyPrice = subscription.price * (30.0 / Double(max(1, subscription.cycleValue)))
                case .months:
                    monthlyPrice = subscription.price / Double(max(1, subscription.cycleValue))
                case .years:
                    monthlyPrice = subscription.price / (12.0 * Double(max(1, subscription.cycleValue)))
                }
                return total + monthlyPrice
            }
        }
    }
    
    func averageSubscriptionCost(for subscriptions: [Subscription]) -> Double {
        guard !subscriptions.isEmpty else { return 0 }
        return totalMonthlySpend(for: subscriptions) / Double(subscriptions.count)
    }
    
    func totalYearlySpend(for subscriptions: [Subscription]) -> Double {
        totalMonthlySpend(for: subscriptions) * 12
    }
    
    func activeSubscriptionsCount(for subscriptions: [Subscription]) -> Int {
        subscriptions.filter { $0.isActive }.count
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
    
    // MARK: - Grouping
    func subscriptionsByCategory(for subscriptions: [Subscription]) -> [String: [Subscription]] {
        Dictionary(grouping: subscriptions, by: { $0.category })
    }
    
    func upcomingSubscriptions(_ subscriptions: [Subscription], within days: Int) -> [Subscription] {
        subscriptions.filter { $0.daysUntilBilling >= 0 && $0.daysUntilBilling <= days }
    }
    
    func overdueSubscriptions(_ subscriptions: [Subscription]) -> [Subscription] {
        subscriptions.filter { $0.daysUntilBilling < 0 }
    }
    
    // MARK: - Search
    func filter(_ subscriptions: [Subscription], by searchText: String) -> [Subscription] {
        if searchText.isEmpty {
            return subscriptions
        }
        return subscriptions.filter { subscription in
            subscription.name.localizedCaseInsensitiveContains(searchText) ||
            subscription.category.localizedCaseInsensitiveContains(searchText)
        }
    }
}
