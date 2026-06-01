//
//  TimHortonsAssignment2AppApp.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI
import SwiftData
@main
struct TimHortonsAssignment2AppApp: App {
    var body: some Scene {
        WindowGroup {
            //declaring Splashscreen
            SplashScreenView()
        }
        
        .modelContainer(for: [Coffee.self, CartItem.self])
    }
}
