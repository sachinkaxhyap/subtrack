//
//  ColorSchemeHelper.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI

struct ColorSchemeHelper {
    
    // MARK: - Gradient Generator
    static func gradientForScheme(_ scheme: String, customHex: String? = nil) -> LinearGradient {
        if scheme == "Custom", let hex = customHex {
            let color = Color(hex: hex)
            // Create a gradient from the custom color
            // For example, mix it with white/black or just a slight variation
            // A simple approach: Color to Color.opacity(0.7)
            return LinearGradient(colors: [color, color.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        
        switch scheme.lowercased() {
        case "blue":
            return LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "purple":
            return LinearGradient(colors: [.purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "green":
            return LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "orange":
            return LinearGradient(colors: [.orange, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "red":
            return LinearGradient(colors: [.red, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "pink":
            return LinearGradient(colors: [.pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
        case "teal":
            return LinearGradient(colors: [.teal, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
        default:
            return LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }
    
    // MARK: - Primary Color for Solid Uses
    static func primaryColorForScheme(_ scheme: String, customHex: String? = nil) -> Color {
        if scheme == "Custom", let hex = customHex {
            return Color(hex: hex)
        }
        
        switch scheme.lowercased() {
        case "blue":
            return .blue
        case "purple":
            return .purple
        case "green":
            return .green
        case "orange":
            return .orange
        case "red":
            return .red
        case "pink":
            return .pink
        case "teal":
            return .teal
        default:
            return .blue
        }
    }
}
