//
//  subtrackApp.swift
//  subtrack
//
//  Created by Sachin Kaxhyap on 17/11/2025.
//

import SwiftUI
import SwiftData

@main
struct subtrackApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        .modelContainer(for: Subscription.self)
    }
}
