//
//  MainTabView.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

enum TabSelection: Hashable {
    case subscriptions, settings, searchTab
}

struct MainTabView: View {
    @State var tabSelection: TabSelection = .subscriptions
    
    var body: some View {
        TabView(selection: $tabSelection) {
            Tab("Subscriptions", systemImage: "creditcard.fill", value: .subscriptions) {
                SubscriptionView()
            }
            
            Tab("Settings", systemImage: "gear", value: .settings) {
                SettingsView()
            }
            
            Tab("Search", systemImage: "magnifyingglass", value: .searchTab, role: .search) {
                SearchView()
            }
        }
        .tint(.purple)
        .tabBarMinimizeBehavior(.onScrollDown)
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: Subscription.self)
}

