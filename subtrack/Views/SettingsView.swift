//
//  SettingsView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI

struct SettingsView: View {
    @State private var currencyManager = CurrencyManager.shared
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Currency")) {
                    Picker("Select Currency", selection: $currencyManager.selectedCurrency) {
                        ForEach(currencyManager.currencies) { currency in
                            HStack {
                                Text(currency.symbol)
                                    .font(.title3)
                                    .frame(width: 30)
                                Text(currency.name)
                                Text("(\(currency.code))")
                                    .foregroundColor(.secondary)
                            }
                            .tag(currency)
                        }
                    }
                    .pickerStyle(.navigationLink)
                    
                    HStack {
                        Text("Current Currency")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("\(currencyManager.selectedCurrency.symbol) (\(currencyManager.selectedCurrency.code))")
                            .fontWeight(.semibold)
                    }
                }
                
                Section(header: Text("About")) {
                    HStack {
                        Text("App Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}

