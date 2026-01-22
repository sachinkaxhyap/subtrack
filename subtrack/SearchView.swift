//
//  SearchView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 21/01/2026.
//

import SwiftUI
import SwiftData

struct SearchView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Subscription.dueDate) private var subscriptions: [Subscription]
    
    @State private var searchText = ""
    @State private var editingSubscription: Subscription?
    
    private var filteredSubscriptions: [Subscription] {
        if searchText.isEmpty {
            return subscriptions
        }
        return subscriptions.filter { subscription in
            subscription.name.localizedCaseInsensitiveContains(searchText) ||
            subscription.category.localizedCaseInsensitiveContains(searchText)
        }
    }
    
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
                
                if subscriptions.isEmpty {
                    emptyStateView
                } else if filteredSubscriptions.isEmpty {
                    noResultsView
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredSubscriptions) { subscription in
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
                                            deleteSubscription(subscription)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Search")
            .searchable(text: $searchText, prompt: "Search subscriptions...")
            .sheet(item: $editingSubscription) { subscription in
                EditSubscriptionView(subscription: subscription)
            }
        }
    }
    
    // MARK: - Empty State (No subscriptions at all)
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 70))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text("No Subscriptions")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Add some subscriptions first to search through them")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
    
    // MARK: - No Results View
    private var noResultsView: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 70))
                .foregroundStyle(
                    .red.gradient
//                    LinearGradient(
//                        colors: [.blue, .purple],
//                        startPoint: .topLeading,
//                        endPoint: .bottomTrailing
//                    )
                )
            
            Text("No Results")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("No subscriptions match \"\(searchText)\"")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
    
    // MARK: - Delete
    private func deleteSubscription(_ subscription: Subscription) {
        modelContext.delete(subscription)
    }
}

#Preview {
    SearchView()
        .modelContainer(for: Subscription.self)
}
