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
    
    let subscription: Subscription
    
    @State private var name: String
    @State private var price: String
    @State private var dueDate: Date
    @State private var selectedCategory: String
    @State private var selectedColorScheme: String
    
    // Constants
    private let categories = ["Entertainment", "Software", "Fitness", "News", "Music", "Cloud Storage", "Education", "Other"]
    private let colorSchemes = ["blue", "purple", "green", "orange", "red", "pink", "teal"]
    
    init(subscription: Subscription) {
        self.subscription = subscription
        _name = State(initialValue: subscription.name)
        _price = State(initialValue: String(format: "%.2f", subscription.price))
        _dueDate = State(initialValue: subscription.dueDate)
        _selectedCategory = State(initialValue: subscription.category)
        _selectedColorScheme = State(initialValue: subscription.colorScheme)
    }
    
    var isValid: Bool {
        !name.isEmpty && !price.isEmpty && (Double(price) ?? 0) > 0
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Subscription Details")) {
                    TextField("Name (e.g., Netflix)", text: $name)
                        .textContentType(.name)
                    
                    HStack {
                        Text(CurrencyManager.shared.currencySymbol)
                            .foregroundColor(.secondary)
                        TextField("0.00", text: $price)
                            .keyboardType(.decimalPad)
                    }
                    
                    DatePicker("Next Billing Date", selection: $dueDate, displayedComponents: .date)
                }
                
                Section(header: Text("Category")) {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section(header: Text("Color Theme")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(colorSchemes, id: \.self) { scheme in
                                ColorThemeButton(
                                    scheme: scheme,
                                    isSelected: selectedColorScheme == scheme,
                                    action: { selectedColorScheme = scheme }
                                )
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                Section {
                    Button(action: updateSubscription) {
                        HStack {
                            Spacer()
                            Text("Update Subscription")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!isValid)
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
        guard isValid, let priceValue = Double(price) else {
            return
        }
        
        subscription.name = name
        subscription.price = priceValue
        subscription.dueDate = dueDate
        subscription.category = selectedCategory
        subscription.colorScheme = selectedColorScheme
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Error updating subscription: \(error)")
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

