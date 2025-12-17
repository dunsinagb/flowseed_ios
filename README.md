# 🌱 Flowseed - Hobby Growth Companion App

A gentle, emotionally rewarding iOS app that helps users nurture their hobbies through tiny daily missions while growing a digital plant companion.

## 📱 Project Overview

Flowseed is built with SwiftUI and SwiftData, featuring:
- Beautiful pastel gradients and rounded UI design
- Emotional onboarding flow (17 screens)
- Digital pet companion that evolves as you complete missions
- 2-3 minute micro-habit missions
- Streak tracking and progress stats
- Local-only data storage (MVP - no backend)

## 🏗️ Architecture

### Tech Stack
- **UI Framework**: SwiftUI
- **Data Persistence**: SwiftData
- **Notifications**: UserNotifications
- **Animation**: Native SwiftUI animations
- **Minimum iOS**: iOS 17.0+

### Project Structure

```
Flowseed/
├── Models/
│   ├── User.swift                 # User profile with energy level
│   ├── Seed.swift                 # Plant companion with evolution stages
│   ├── Hobby.swift                # User hobbies with categories
│   ├── Mission.swift              # Daily missions with templates
│   └── Streak.swift               # Streak tracking and milestones
│
├── ViewModels/
│   ├── OnboardingViewModel.swift  # Onboarding flow state
│   ├── MissionViewModel.swift     # Mission and timer logic
│   └── AppViewModel.swift         # App-level state management
│
├── Services/
│   ├── NotificationManager.swift  # Local notifications
│   ├── MissionGenerator.swift     # Daily mission generation
│   └── SeedEvolutionManager.swift # Growth progression logic
│
├── Views/
│   ├── Onboarding/               # 17 onboarding screens
│   │   ├── OnboardingFlow.swift
│   │   ├── SplashScreen.swift
│   │   ├── IntroductionScreen.swift
│   │   ├── ColorSelectionScreen.swift
│   │   ├── PersonalitySelectionScreen.swift
│   │   ├── HobbySelectionScreen.swift
│   │   └── ... (and more)
│   │
│   ├── Home/
│   │   └── HomeView.swift        # Main screen with mascot + mission
│   │
│   ├── Timer/
│   │   ├── TimerView.swift       # Radial countdown timer
│   │   └── CompletionAnimationView.swift
│   │
│   ├── Stats/
│   │   └── StatsView.swift       # Progress tracking
│   │
│   ├── Settings/
│   │   └── SettingsView.swift    # App preferences
│   │
│   └── Shared/
│       ├── FlowseedButton.swift  # Reusable button components
│       ├── FlowseedCard.swift    # Card container
│       └── MascotView.swift      # Animated mascot display
│
├── Utilities/
│   └── DesignSystem.swift        # Colors, gradients, typography
│
├── FLOWSEEDApp.swift             # App entry point
└── ContentView.swift              # Root view with navigation
```

## 🎨 Design System

### Color Palette
- **Primary**: Mint Green (#6CCF88, #A8EDC6, #D7F8E4)
- **Pastels**: Pink, Lavender, Peach, Sky
- **Neutrals**: Gray scale from 50-900

### Gradients
- Mint Bloom
- Pink Petal
- Lavender Haze
- Peach Glow
- Sky Dream

### Typography
- Font: SF Pro Rounded
- Sizes: 10pt - 40pt
- Weights: Regular (400), Medium (500), Semibold (600), Bold (700)

### Spacing
- 5XS: 2px → 5XL: 256px
- Standard: 16px (spacingS)

### Border Radius
- Small: 2px
- Base: 4px
- Large: 12px
- XL: 16px
- XXL: 24px
- XXXL: 40px

## 🌱 Core Features

### 1. Onboarding Flow
17-screen emotional journey:
1. Splash & Introduction
2. Seed customization (color, personality, name)
3. User profile (name, goals, energy level)
4. Hobby selection (2-5 hobbies)
5. Time preferences
6. Notification permissions
7. Plan generation with animation
8. Welcome screen

### 2. Mascot Evolution System
**Stages** (MVP: 1-3):
- **Seedling**: Round seed with eyes
- **Sprout**: Seed with first leaf
- **Sapling**: Stem with two leaves
- Future: Budling, Bloomie, Flourish

**Evolution triggers**:
- 1 mission → Sprout
- 3 missions → Sapling
- Streak milestones → Growth animations

### 3. Mission Generator
**Logic**:
- Selects from user's chosen hobbies
- Weights towards less-completed activities
- Adjusts duration based on energy level
- One mission per day

**Example missions**:
- Drawing: "Sketch one object you can see"
- Writing: "Write one sentence you like"
- Reading: "Read two paragraphs"
- Yoga: "Do one sun salutation"

### 4. Timer & Completion
- Radial countdown animation
- 2-3 minute duration
- "Skip" option for early completion
- Sparkle completion animation
- Automatic XP and streak updates

### 5. Streak System
- Current streak counter
- Longest streak record
- Total missions completed
- Milestone messages (3, 7, 14, 30 days)
- Auto-reset if missed >1 day

### 6. Stats Screen
- Mascot growth progress
- XP and evolution tracker
- Streak statistics
- Mission completion rate
- Hobby breakdown chart

## 📊 Data Models

### User
```swift
- id: UUID
- name: String
- energyLevel: EnergyLevel (.low, .medium, .high)
- preferredTime: Date
- hasCompletedOnboarding: Bool
- hobbies: [Hobby]
- missions: [Mission]
- seed: Seed
- streak: Streak
```

### Seed
```swift
- id: UUID
- name: String
- color: SeedColor (mint, pink, lavender, peach, sky)
- personality: SeedPersonality (cheerful, calm, curious, playful)
- stage: SeedStage (seedling → flourish)
- experiencePoints: Int
```

### Mission
```swift
- id: UUID
- hobbyID: UUID
- hobbyName: String
- description: String
- durationMinutes: Int
- date: Date
- isCompleted: Bool
```

## 🔔 Notifications

- Daily mission reminder at user's preferred time
- Streak reminder at 8 PM
- Mission completion celebrations
- Requires user authorization

## 🚀 Getting Started

### Prerequisites
- Xcode 15.0+
- iOS 17.0+ target
- Swift 5.9+

### Setup
1. Open `FLOWSEED.xcodeproj` in Xcode
2. Select your development team
3. Build and run on simulator or device

### First Run
1. Complete onboarding flow
2. Create your seed companion
3. Select hobbies
4. Set preferred notification time
5. Start your first mission!

## 🎯 Mission Generation Logic

```swift
1. Check if mission exists for today
2. If not, select hobby:
   - 60% chance: least completed hobby
   - 25% chance: second least
   - 15% chance: random
3. Get mission template for hobby
4. Adjust duration based on energy level:
   - Low: -1 minute
   - Medium: base duration
   - High: +1 minute
5. Create and save mission
```

## 📈 Evolution Logic

```swift
func processMissionCompletion(seed: Seed) {
    seed.experiencePoints += 1

    if seed.experiencePoints >= seed.stage.requiredXP {
        if let nextStage = seed.stage.nextStage {
            seed.stage = nextStage
            showEvolutionAnimation()
        }
    }
}
```

## 🎨 UI Components

### FlowseedButton
Primary, secondary, and outline styles with shadows

### FlowseedCard
White card with gradient option and rounded corners

### MascotView
Animated plant companion with stage-based visuals

### RadialTimerView
Circular progress indicator with time display

### SelectableChip
Rounded pill button for hobby/option selection

## 🔄 Navigation Flow

```
ContentView (Root)
├── OnboardingFlow (if first launch)
│   └── 17 sequential screens
│
└── MainTabView (after onboarding)
    ├── HomeView (Tab 0)
    │   └── TimerView (fullScreenCover)
    │       └── CompletionAnimationView
    ├── StatsView (Tab 1)
    └── SettingsView (Tab 2)
```

## 📝 Predefined Hobbies

**Creative**: Drawing, Writing, Photography, Music, Crafting
**Physical**: Yoga, Walking, Dancing, Stretching
**Learning**: Reading, Language Learning, Podcasts, Journaling
**Mindful**: Meditation, Breathing, Gratitude
**Social**: Calling Friends, Messaging, Playing Games

## 🎬 Animations

1. **Mascot Float**: Continuous up/down bounce
2. **Sparkle Burst**: 8-point star explosion
3. **Evolution Glow**: Radial gradient pulse
4. **Progress Circle**: Smooth trim animation
5. **Completion Scale**: Spring-based grow/shrink

## 🐛 Known Limitations (MVP)

- No backend/cloud sync
- Single device only
- Limited to 3 mascot stages
- No social features
- No accessory shop
- No seasonal variants
- Mission templates are pre-defined

## 🔮 Future Enhancements (v2+)

- [ ] iCloud sync
- [ ] More evolution stages (4-6)
- [ ] Customizable mission creation
- [ ] Seasonal mascot variants
- [ ] Accessory shop with rewards
- [ ] Community garden (social)
- [ ] Habit streaks for specific hobbies
- [ ] Weekly/monthly challenges
- [ ] Premium subscription
- [ ] Widget support
- [ ] Apple Watch companion

## 📄 License

Private project - All rights reserved

## 👨‍💻 Author

Built with Claude Code following the Flowseed PRD v1

---

**Version**: 1.0.0 (MVP)
**Last Updated**: December 2025
**Build**: Production-ready foundation for App Store submission
