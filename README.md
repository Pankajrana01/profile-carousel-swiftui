# ProfileCarouselView

<img src="https://i.postimg.cc/mgBkdCqT/photo-collage-png.png" width="300"/>

<img src="https://i.postimg.cc/mz1HpfV1/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-02-57.png" width="300"/>

<img src="https://i.postimg.cc/ph5FcbkZ/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-00.png" width="300"/>

<img src="https://i.postimg.cc/gL96fSB3/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-05.png" width="300"/>

<img src="https://i.postimg.cc/N2hrWJP8/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-13.png" width="300"/>

<img src="https://i.postimg.cc/QKLWR4np/Simulator-Screenshot-i-Phone-17-Pro-2026-07-16-at-18-03-16.png" width="300"/>



A SwiftUI profile card component with a Tinder/Hinge-style swipeable card
stack, an expandable "full profile" glass sheet, and a matching filter
sheet — all built with native SwiftUI, no third-party dependencies.

## Requirements

- iOS 16+
- Xcode 15+
- Swift 5.9+

## Setup

1. Drop `ProfileCarouselView.swift` into your project.
2. Add five images to `Assets.xcassets` named **`bg1`** through **`bg5`**
   (Image Sets, not loose files) — these are used as the hero/background
   photo for each sample profile. Swap in your own asset names in
   `sampleProfiles` if you'd rather use different ones.
3. Set `ProfileCarouselView()` as your root view (or push/present it) to
   try it out. A `#Preview` is included for canvas previews.

## What's included

| Type | Purpose |
|---|---|
| `Profile` | Model for a single profile (name, handle, bio, stats, tags, image, testimonial). |
| `ProfileCarouselView` | Root view — hero background, top bar, card stack, gestures. |
| `RoundedCorner` | `Shape` helper for rounding only the top corners of the expanded sheet. |
| `FlowLayout` | Custom `Layout` that wraps the tag pills onto multiple rows. |
| `FilterOptions` / `FilterView` | A standard-iOS-style filter sheet (sort + toggles), themed to match the app. |

## Interactions

**Collapsed state** — a bottom-sheet-style card shows the current
profile's name, handle, bio, stats, and a Follow button. The next
profile peeks out from behind it, scaled down and slightly rotated.

- **Swipe left / right** → switch to the next / previous profile.
- **Swipe up**, or tap **"See profile"** → expand the current profile.

**Expanded state** — the card becomes a frosted-glass sheet over the
blurred hero photo. It does **not** cover the full screen — the top bar
and a strip of the photo stay visible above it, and only the top corners
are rounded (a real bottom-sheet silhouette). All profile info (tags,
creations carousel, testimonial) is visible at once — no internal
scrolling.

- **Swipe down**, or tap the back-arrow icon → collapse back to the card
  stack.
- Horizontal profile-swiping is disabled while expanded, so it doesn't
  conflict with the vertical gesture.

**Filter sheet** — tap **Filter** in the top bar to open a themed,
standard-iOS filter sheet (grouped list, single-select sort rows with a
checkmark, toggle rows, reset, Cancel/Done). It's presented as a
resizable sheet (`.medium` / `.large` detents) styled with the app's
dark palette instead of the default white iOS sheet background.

## Customization

- **Colors** — all tokens live in the `Color` extension at the top of
  the file (`cardBG`, `pillBG`, `followGradient`, `sparkleGradient`,
  etc.). Change them once, everything updates.
- **Profiles** — edit or extend the `sampleProfiles` array. Each profile
  needs a unique `imageName` matching an asset in `Assets.xcassets`.
- **Sheet height** — `expandedTopInset` (on `ProfileCarouselView`)
  controls how much of the screen stays visible above the expanded
  sheet.
- **Filter options** — add fields to `FilterOptions` and corresponding
  rows/toggles in `FilterView`. Wiring the selected filters into actual
  sorting/filtering of `profiles` is left as a next step — `filters` is
  already held as state on `ProfileCarouselView` and updates whenever
  the sheet's Done button is tapped.

## Known notes

- `RoundedCorner` uses `UIBezierPath` / `UIRectCorner`, which come from
  UIKit. SwiftUI on iOS pulls this in automatically, but add
  `import UIKit` explicitly if you see a missing-type error in an
  unusual project setup.
- `.presentationBackground(...)` (used on `FilterView`) requires
  iOS 16.4+. On earlier deployment targets, remove it and theme the
  sheet via a `UIHostingController` background workaround instead. 


🚀 Built With

Swift • SwiftUI • Gestures • Animations • Haptics • iOS

🔗 Connect & Explore

LinkedIn Project Showcase:
https://lnkd.in/p/gxgVPMqh

If you like this project, don't forget to ⭐ star the repository!

Designed & Developed with ❤️ using SwiftUI
