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
    @FocusState private var isSearchFocused: Bool
    @State private var viewModel = SubscriptionViewModel()
    
    private var filteredSubscriptions: [Subscription] {
        viewModel.filter(subscriptions, by: searchText)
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
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "No Subscriptions",
                        message: "Add some subscriptions first to search through them",
                        buttonTitle: nil,
                        action: nil
                    )
                } else if filteredSubscriptions.isEmpty {
                    EmptyStateView(
                        icon: "doc.text.magnifyingglass",
                        title: "No Results",
                        message: "No subscriptions match \"\(searchText)\"",
                        buttonTitle: nil,
                        action: nil
                    )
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
                                            viewModel.deleteSubscription(subscription, from: modelContext)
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
            .searchFocused($isSearchFocused)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    isSearchFocused = true
                }
            }
            .sheet(item: $editingSubscription) { subscription in
                EditSubscriptionView(subscription: subscription)
            }
        }
    }
}

#Preview {
    SearchView()
        .modelContainer(for: Subscription.self)
}
