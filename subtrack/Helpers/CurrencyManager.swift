//
//  CurrencyManager.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import Foundation
import SwiftUI

struct Currency: Identifiable, Hashable {
    let id = UUID()
    let code: String
    let symbol: String
    let name: String
}

@Observable
class CurrencyManager {
    static let shared = CurrencyManager()
    
    // Available currencies
    let currencies: [Currency] = [
        Currency(code: "INR", symbol: "₹", name: "Indian Rupee"),
        Currency(code: "USD", symbol: "$", name: "US Dollar"),
        Currency(code: "EUR", symbol: "€", name: "Euro"),
        Currency(code: "GBP", symbol: "£", name: "British Pound"),
        Currency(code: "JPY", symbol: "¥", name: "Japanese Yen"),
        Currency(code: "AUD", symbol: "A$", name: "Australian Dollar"),
        Currency(code: "CAD", symbol: "C$", name: "Canadian Dollar"),
        Currency(code: "CHF", symbol: "Fr", name: "Swiss Franc"),
        Currency(code: "CNY", symbol: "¥", name: "Chinese Yuan"),
        Currency(code: "AED", symbol: "د.إ", name: "UAE Dirham")
    ]
    
    private let userDefaults = UserDefaults.standard
    private let currencyCodeKey = "selectedCurrencyCode"
    
    var selectedCurrency: Currency {
        didSet {
            userDefaults.set(selectedCurrency.code, forKey: currencyCodeKey)
        }
    }
    
    private init() {
        // Load saved currency or default to INR (Rupee)
        let savedCode = userDefaults.string(forKey: currencyCodeKey) ?? "INR"
        selectedCurrency = currencies.first { $0.code == savedCode } ?? currencies[0]
    }
    
    var currencySymbol: String {
        selectedCurrency.symbol
    }
    
    func formattedPrice(_ price: Double) -> String {
        return "\(currencySymbol)\(String(format: "%.2f", price))"
    }
}

