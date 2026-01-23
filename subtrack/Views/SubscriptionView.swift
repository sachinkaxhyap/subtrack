//
//  SubscriptionView.swift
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
                        TotalSpendCard(
                            monthlySpend: viewModel.totalMonthlySpend(for: subscriptions),
                            activeCount: viewModel.activeSubscriptionsCount(for: subscriptions),
                            averageCost: viewModel.averageSubscriptionCost(for: subscriptions),
                            yearlySpend: viewModel.totalYearlySpend(for: subscriptions)
                        )
                        .padding(.horizontal)
                        .padding(.top, 10)
                        
                        // Subscriptions Section
                        if subscriptions.isEmpty {
                            EmptyStateView {
                                showingAddSubscription = true
                            }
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
        }
    }
}

#Preview {
    SubscriptionView()
        .modelContainer(for: Subscription.self)
}
