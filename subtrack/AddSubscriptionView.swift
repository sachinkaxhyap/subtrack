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
    
    @State private var viewModel = AddSubscriptionViewModel()
    @State private var currencyManager = CurrencyManager.shared
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Subscription Details")) {
                    TextField("Name (e.g., Netflix)", text: $viewModel.name)
                        .textContentType(.name)
                    
                    HStack {
                        Text(currencyManager.currencySymbol)
                            .foregroundColor(.secondary)
                        TextField("0.00", text: $viewModel.price)
                            .keyboardType(.decimalPad)
                    }
                    
                    DatePicker("Next Billing Date", selection: $viewModel.dueDate, displayedComponents: .date)
                }
                
                Section(header: Text("Category")) {
                    Picker("Category", selection: $viewModel.selectedCategory) {
                        ForEach(viewModel.categories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section(header: Text("Color Theme")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(viewModel.colorSchemes, id: \.self) { scheme in
                                ColorThemeButton(
                                    scheme: scheme,
                                    isSelected: viewModel.selectedColorScheme == scheme,
                                    action: { viewModel.selectedColorScheme = scheme }
                                )
                            }
                        }
                        .padding(.vertical, 8)
                        
                        
                    }
                }
                
                Section {
                    Button(action: addSubscription) {
                        HStack {
                            Spacer()
                            Text("Add Subscription")
                                .fontWeight(.semibold)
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
        if viewModel.addSubscription(to: modelContext) {
            dismiss()
        }
    }
}

struct ColorThemeButton: View {
    let scheme: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            RoundedRectangle(cornerRadius: 12)
                .fill(ColorSchemeHelper.gradientForScheme(scheme))
                .frame(width: 50, height: 50)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 3)
                )
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
    }
}

#Preview {
    AddSubscriptionView()
        .modelContainer(for: Subscription.self)
}

