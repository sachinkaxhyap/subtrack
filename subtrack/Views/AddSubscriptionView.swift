//
//  AddSubscriptionView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

struct AddSubscriptionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel = SubscriptionFormViewModel()
    
    var body: some View {
        NavigationStack {
            Form {
                SubscriptionFormView(viewModel: viewModel)
                
                Section {
                    Button(action: addSubscription) {
                        HStack {
                            Spacer()
                            Text("Add Subscription")
                            Spacer()
                        }
                    }
                    .disabled(!viewModel.isValid)
                }
            }
            .navigationTitle("New Subscription")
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
    
    private func addSubscription() {
        if viewModel.save(to: modelContext) {
            dismiss()
        }
    }
}

#Preview {
    AddSubscriptionView()
        .modelContainer(for: Subscription.self)
}
