//
//  SubscriptionFormView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI

struct SubscriptionFormView: View {
    @Bindable var viewModel: SubscriptionFormViewModel
    let currencyManager = CurrencyManager.shared
    
    /// Returns max value based on selected cycle period: 31 days, 12 months, 100 years
    private var maxCycleValue: Int {
        maxValue(for: viewModel.selectedCyclePeriod)
    }
    
    private func maxValue(for period: CyclePeriod) -> Int {
        switch period {
        case .days: return 31
        case .months: return 12
        case .years: return 100
        }
    }
    
    var body: some View {
        Group {
            Section(header: Text("Subscription Details")) {
                TextField("Name (e.g., Netflix)", text: $viewModel.name)
                    .textContentType(.name)
                
                HStack {
                    Text(currencyManager.currencySymbol)
                        .foregroundColor(.secondary)
                    TextField("0.00", text: $viewModel.price)
                        .keyboardType(.decimalPad)
                }
                
                DatePicker("First Billing Date", 
                           selection: $viewModel.dueDate, 
                           displayedComponents: .date)
            }
            
            Section(header: Text("Type")) {
                Picker("Type", selection: $viewModel.selectedType) {
                    ForEach(SubscriptionType.allCases, id: \.self) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                .pickerStyle(.segmented)
                
                if viewModel.selectedType == .recurring {
                    HStack {
                        Text("Repeat every")
                        Spacer()
                        Picker("", selection: $viewModel.cycleValue) {
                            ForEach(1...maxCycleValue, id: \.self) { i in
                                Text("\(i)").tag(i)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(width: 80, height: 100)
                        
                        Picker("", selection: $viewModel.selectedCyclePeriod) {
                            ForEach(CyclePeriod.allCases, id: \.self) { period in
                                Text(viewModel.cycleValue == 1 ? String(period.rawValue.dropLast()) : period.rawValue).tag(period)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(width: 100, height: 100)
                        .onChange(of: viewModel.selectedCyclePeriod) { _, newPeriod in
                            // Clamp cycleValue to new max when period changes
                            let newMax = maxValue(for: newPeriod)
                            if viewModel.cycleValue > newMax {
                                viewModel.cycleValue = newMax
                            }
                        }
                    }
                }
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
                            if scheme == "Custom" {
                                Button(action: { viewModel.selectedColorScheme = scheme }) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(viewModel.customColor)
                                            .frame(width: 50, height: 50)
                                        
                                        Image(systemName: "paintpalette.fill")
                                            .foregroundColor(.white)
                                            .shadow(radius: 1)
                                    }
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(viewModel.selectedColorScheme == scheme ? Color.primary : Color.clear, lineWidth: 3)
                                    )
                                    .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                                }
                            } else {
                                ColorThemeButton(
                                    scheme: scheme,
                                    isSelected: viewModel.selectedColorScheme == scheme,
                                    action: { viewModel.selectedColorScheme = scheme }
                                )
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                if viewModel.selectedColorScheme == "Custom" {
                    ColorPicker("Select Custom Color", selection: $viewModel.customColor, supportsOpacity: false)
                }
            }
        }
    }
}
