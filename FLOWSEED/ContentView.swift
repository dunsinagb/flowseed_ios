//
//  ContentView.swift
//  FLOWSEED
//
//  Created by Dunsin Agbolabori on 12/5/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    @State private var appViewModel = AppViewModel()
    @State private var showOnboarding = false

    private var hasCompletedOnboarding: Bool {
        users.first?.hasCompletedOnboarding ?? false
    }

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingFlow(isComplete: $showOnboarding)
            }
        }
        .onAppear {
            appViewModel.loadUser(from: modelContext)
        }
        .onChange(of: showOnboarding) { _, newValue in
            if newValue {
                appViewModel.loadUser(from: modelContext)
                appViewModel.generateDailyMissionIfNeeded(modelContext: modelContext)
            }
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(1)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .accentColor(.flowseedPrimary)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [User.self, Seed.self, Hobby.self, Mission.self, Streak.self])
}
