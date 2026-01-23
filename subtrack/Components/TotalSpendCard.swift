//
//  TotalSpendCard.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI

struct TotalSpendCard: View {
    let monthlySpend: Double
    let activeCount: Int
    let averageCost: Double
    let yearlySpend: Double
    
    private let currencyManager = CurrencyManager.shared
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Monthly Spend")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("\(currencyManager.currencySymbol)\(monthlySpend, specifier: "%.2f")")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                }
                
                Spacer()
                
                // Stats icon
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 50))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue.opacity(0.6), .purple.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            Divider()
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Active")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(activeCount)")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Average")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(currencyManager.currencySymbol)\(averageCost, specifier: "%.2f")")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Yearly")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(currencyManager.currencySymbol)\(yearlySpend, specifier: "%.0f")")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.1), radius: 12, x: 0, y: 6)
        )
    }
}

#Preview {
    TotalSpendCard(
        monthlySpend: 124.50,
        activeCount: 5,
        averageCost: 24.90,
        yearlySpend: 1494.00
    )
    .padding()
}
