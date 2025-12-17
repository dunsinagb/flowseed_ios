//
//  FLOWSEEDApp.swift
//  FLOWSEED
//
//  Created by Dunsin Agbolabori on 12/5/25.
//

import SwiftUI
import SwiftData

@main
struct FLOWSEEDApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [User.self, Seed.self, Hobby.self, Mission.self, Streak.self])
    }
}
