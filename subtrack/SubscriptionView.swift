//
//  ContentView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

struct SubscriptionView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Subscription.dueDate) private var subscriptions: [Subscription]
    
    @State private var viewModel = SubscriptionViewModel()
    @State private var showingAddSubscription = false
    @State private var editingSubscription: Subscription?
    @State private var currencyManager = CurrencyManager.shared
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [Color(.systemBackground), Color(.systemGray6)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Total Monthly Spend Card
                        totalSpendCard
                            .padding(.horizontal)
                            .padding(.top, 10)
                        
                        // Subscriptions Section
                        if !viewModel.hasSubscriptions {
                            emptyStateView
                        } else {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Your Subscriptions")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .padding(.horizontal)
                                
                                ForEach(subscriptions) { subscription in
                                    SubscriptionCardView(subscription: subscription)
                                        .padding(.horizontal)
                                        .onTapGesture {
                                            editingSubscription = subscription
                                        }
                                        .contextMenu {
                                            Button {
                                                editingSubscription = subscription
                                            } label: {
                                                Label("Edit", systemImage: "pencil")
                                            }
                                            
                                            Button(role: .destructive) {
                                                viewModel.deleteSubscription(subscription, from: modelContext)
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                }
                            }
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .navigationTitle("SubTrack")
            
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddSubscription = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2)
                            .symbolRenderingMode(.hierarchical)
                    }
                }
            }
            .sheet(isPresented: $showingAddSubscription) {
                AddSubscriptionView()
            }
            .sheet(item: $editingSubscription) { subscription in
                EditSubscriptionView(subscription: subscription)
            }
            .onChange(of: subscriptions) { _, newValue in
                viewModel.refreshSubscriptions(newValue)
            }
            .onAppear {
                viewModel.refreshSubscriptions(subscriptions)
            }
        }
    }
    
    // MARK: - Total Spend Card
    private var totalSpendCard: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Monthly Spend")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("\(currencyManager.currencySymbol)\(viewModel.totalMonthlySpend, specifier: "%.2f")")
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
                    Text("\(viewModel.activeSubscriptionsCount)")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Average")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(currencyManager.currencySymbol)\(viewModel.averageSubscriptionCost, specifier: "%.2f")")
                        .font(.title3)
                        .fontWeight(.semibold)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Yearly")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(currencyManager.currencySymbol)\(viewModel.totalYearlySpend, specifier: "%.0f")")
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
    
    // MARK: - Empty State
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "creditcard.trianglebadge.exclamationmark")
                .font(.system(size: 70))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text("No Subscriptions Yet")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Tap the + button to add your first subscription")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button {
                showingAddSubscription = true
            } label: {
                Text("Get Started")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.top, 8)
        }
        .padding(.top, 80)
    }
    
}

#Preview {
    SubscriptionView()
        .modelContainer(for: Subscription.self)
}
