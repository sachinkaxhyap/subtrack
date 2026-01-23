//
//  SubscriptionCardView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI

struct SubscriptionCardView: View {
    let subscription: Subscription
    @State private var currencyManager = CurrencyManager.shared
    
    /// Returns the appropriate price period label based on subscription type and cycle
    private var pricePeriodLabel: String {
        switch subscription.type {
        case .lifetime:
            return "one-time"
        case .trial:
            return "trial"
        case .recurring:
            let value = subscription.cycleValue
            let period: String
            switch subscription.cyclePeriod {
            case .days:
                period = value == 1 ? "day" : "days"
            case .months:
                period = value == 1 ? "month" : "months"
            case .years:
                period = value == 1 ? "year" : "years"
            }
            return value == 1 ? "/ \(period)" : "/ \(value) \(period)"
        }
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // Left accent bar with gradient
            RoundedRectangle(cornerRadius: 8)
                .fill(ColorSchemeHelper.gradientForScheme(subscription.colorScheme, customHex: subscription.customColorHex))
                .frame(width: 6)
            
            VStack(alignment: .leading, spacing: 8) {
                // Subscription name
                Text(subscription.name)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                
                // Category badge
                HStack(spacing: 12) {
                    Text(subscription.category)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(ColorSchemeHelper.gradientForScheme(subscription.colorScheme, customHex: subscription.customColorHex).opacity(0.2))
                        .cornerRadius(12)
                        .foregroundColor(.primary)
                    
                    // Days until billing
                    if subscription.type == .lifetime {
                        Text("Lifetime")
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.green.opacity(0.2))
                            .cornerRadius(12)
                            .foregroundColor(.green)
                    } else if subscription.daysUntilBilling >= 0 {
                        HStack(spacing: 4) {
                            Image(systemName: "calendar")
                                .font(.caption2)
                            Text(subscription.type == .trial ? "\(subscription.daysUntilBilling) days left" : "\(subscription.daysUntilBilling) days")
                                .font(.caption)
                        }
                        .foregroundColor(.secondary)
                    } else {
                        HStack(spacing: 4) {
                            Image(systemName: "exclamationmark.circle.fill")
                                .font(.caption2)
                            Text("Overdue")
                                .font(.caption)
                        }
                        .foregroundColor(.red)
                    }
                }
                
                // Due date
                if subscription.type == .lifetime {
                    Text("One-time payment")
                        .font(.caption)
                        .foregroundColor(.secondary)
                } else {
                    Text("\(subscription.type == .trial ? "Trial ends" : "Next billing"): \(subscription.nextBillingDate)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // Price on the right
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(currencyManager.currencySymbol)\(subscription.price, specifier: "%.2f")")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(ColorSchemeHelper.primaryColorForScheme(subscription.colorScheme, customHex: subscription.customColorHex))
                
                Text(pricePeriodLabel)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AnyShapeStyle(ColorSchemeHelper.gradientForScheme(subscription.colorScheme, customHex: subscription.customColorHex).opacity(0.3)), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}
