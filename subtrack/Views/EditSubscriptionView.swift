//
//  EditSubscriptionView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

struct EditSubscriptionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: SubscriptionFormViewModel
    
    init(subscription: Subscription) {
        _viewModel = State(initialValue: SubscriptionFormViewModel(subscription: subscription))
    }
    
    var body: some View {
        NavigationStack {
            Form {
                SubscriptionFormView(viewModel: viewModel)
                
                Section {
                    Button(action: updateSubscription) {
                        HStack {
                            Spacer()
                            Text("Update Subscription")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!viewModel.isValid)
                }
            }
            .navigationTitle("Edit Subscription")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func updateSubscription() {
        if viewModel.save(to: modelContext) {
            dismiss()
        }
    }
}

#Preview {
    let container = try! ModelContainer(for: Subscription.self)
    let subscription = Subscription(
        name: "Netflix",
        price: 9.99,
        dueDate: Date(),
        category: "Entertainment",
        colorScheme: "red"
    )
    
    return EditSubscriptionView(subscription: subscription)
        .modelContainer(container)
}
