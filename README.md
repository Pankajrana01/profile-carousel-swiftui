# ProfileCarouselView

<img src="https://i.postimg.cc/mgBkdCqT/photo-collage-png.png" width="300"/>

<img src="https://i.postimg.cc/mz1HpfV1/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-02-57.png" width="300"/>

<img src="https://i.postimg.cc/ph5FcbkZ/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-00.png" width="300"/>

<img src="https://i.postimg.cc/gL96fSB3/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-05.png" width="300"/>

<img src="https://i.postimg.cc/N2hrWJP8/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-13.png" width="300"/>

<img src="https://i.postimg.cc/QKLWR4np/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-16.png" width="300"/>


# 💜 SwiftUI Profile Carousel – Interactive Dating Profile Experience

A modern, interactive profile discovery experience built entirely with **SwiftUI**, inspired by Tinder and Hinge-style profile interactions.

This project features a swipeable profile card stack, expandable full-profile glass sheet, interactive filter panel, and fluid gesture-driven animations — all implemented using native Apple frameworks with **zero third-party dependencies**.

## 📱 App Preview

<!-- Add your project screenshots here -->

<img src="https://i.postimg.cc/mgBkdCqT/photo-collage-png.png" width="300"/> <img src="https://i.postimg.cc/mz1HpfV1/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-02-57.png" width="300"/> <img src="https://i.postimg.cc/ph5FcbkZ/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-00.png" width="300"/> <img src="https://i.postimg.cc/gL96fSB3/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-05.png" width="300"/> <img src="https://i.postimg.cc/N2hrWJP8/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-13.png" width="300"/> <img src="https://i.postimg.cc/QKLWR4np/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-16.png" width="300"/>

## ✨ Key Features

- **Swipeable Profile Cards:** Tinder/Hinge-inspired stacked card interface.
- **Interactive Gestures:** Swipe left/right to navigate between profiles.
- **Expandable Profile Sheet:** Reveal complete profile details with swipe-up interactions.
- **Glassmorphism UI:** Frosted-glass profile sheet with blurred background effects.
- **Dynamic Card Stack:** Layered cards with scale, rotation, and depth animations.
- **Custom Filter Sheet:** Sort options, interactive toggles, reset, Cancel and Done actions.
- **Custom Flow Layout:** Automatically wraps profile tags into multiple rows.
- **Smooth Transitions:** Native SwiftUI animations for fluid interactions.
- **Reusable Components:** Modular views and models designed for easy customization.
- **Zero Dependencies:** Built entirely with native Apple frameworks.

## 🔄 Interaction Experience

### 1. Collapsed Profile View

- Browse profiles through an interactive stacked-card layout.
- Swipe left or right to navigate between profiles.
- Preview the next profile behind the active card.
- View profile information, statistics, and Follow action.
- Swipe up or tap **See Profile** to expand profile details.

### 2. Expanded Profile View

- Full profile information displayed inside a frosted-glass sheet.
- Blurred hero image background.
- Profile tags, creations carousel, and testimonials.
- Smooth swipe-down gesture to collapse the expanded sheet.
- Horizontal profile navigation disabled while expanded to prevent gesture conflicts.

### 3. Interactive Filter Sheet

- Native iOS-style filter presentation.
- Single-selection sorting options.
- Customizable filter toggles.
- Reset, Cancel, and Done actions.
- Resizable presentation with medium and large sheet detents.

## 🏗 Architecture & Components

| Component | Responsibility |
|---|---|
| `Profile` | Profile data model containing personal information, stats, tags and testimonials. |
| `ProfileCarouselView` | Main screen managing the hero background, card stack, gestures and presentation states. |
| `RoundedCorner` | Custom shape for selectively rounding sheet corners. |
| `FlowLayout` | Custom SwiftUI layout for wrapping profile tags. |
| `FilterOptions` | Model representing profile filter and sorting preferences. |
| `FilterView` | Interactive filter sheet with sorting and toggle controls. |

## 🛠 Tech Stack

| Technology | Purpose |
|---|---|
| Swift 5.9+ | Core programming language |
| SwiftUI | Declarative UI development |
| Custom Layout | Dynamic tag wrapping |
| Gesture APIs | Swipe, drag and interactive gestures |
| Animations | Card transitions and sheet expansion |
| Material Effects | Frosted-glass UI |
| UIKit | Custom rounded-corner path support |
| Xcode 15+ | Development environment |

## 📋 Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+
- No third-party libraries required.

## 🚀 Getting Started

### 1. Add the Source File

Add `ProfileCarouselView.swift` to your Xcode project.

### 2. Add Image Assets

Create five image sets inside `Assets.xcassets`:

- `bg1`
- `bg2`
- `bg3`
- `bg4`
- `bg5`

These images are used as hero/background photos for the sample profiles.

### 3. Launch the Experience

Set `ProfileCarouselView()` as your root view:

```swift
import SwiftUI

@main
struct ProfileCarouselApp: App {
    var body: some Scene {
        WindowGroup {
            ProfileCarouselView()
        }
    }
}
```

A SwiftUI `#Preview` is also included for Xcode canvas previews.

## 🎨 Customization

The component is designed to be easily customized:

- **Colors:** Update the centralized Color extension to customize card backgrounds, pills, gradients and visual themes.
- **Profiles:** Modify the `sampleProfiles` array to add your own profile data.
- **Images:** Replace the `bg1`–`bg5` assets with your own images.
- **Sheet Height:** Adjust `expandedTopInset` to control the expanded sheet position.
- **Filters:** Extend `FilterOptions` and `FilterView` to introduce additional filtering preferences.

**Note:** Filter selection state is implemented. Connecting those selections to actual profile sorting and filtering is left as a future enhancement.

## 💡 Engineering Highlights

This project explores several advanced SwiftUI concepts:

1. Gesture coordination between horizontal card swiping and vertical sheet expansion.
2. Managing interactive presentation states.
3. Building layered card stacks with depth and rotation effects.
4. Implementing custom SwiftUI `Layout` for dynamic content wrapping.
5. Creating reusable bottom-sheet interfaces with selective corner rounding.
6. Using material effects and background blur for glassmorphism.
7. Designing native iOS filter sheets with configurable presentation detents.
8. Building reusable, dependency-free UI components.

## 🔮 Future Improvements

- Connect filter selections to real profile sorting and filtering.
- Add profile matching and discovery logic.
- Integrate remote profile data.
- Add persistent follow and interaction states.
- Introduce advanced card transition effects.

## 🚀 Built With

**Swift • SwiftUI • Gestures • Animations • Custom Layout • Material Effects • UIKit • iOS**

## 🔗 Connect & Explore

**LinkedIn Project Showcase:**  
https://lnkd.in/p/gxgVPMqh

If you like this project, don't forget to ⭐ star the repository!

---

**Designed & Developed with ❤️ using SwiftUI**


