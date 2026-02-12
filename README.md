# OmniWatch

A SwiftUI watchOS app that recreates the classic Omnitrix from Ben 10 with a rotating dial to switch between alien silhouettes, tap-to-select activation, animations, and haptic feedback.

## Features

- **Rotating Dial Interface**: Use the Digital Crown to rotate through 10 different alien forms
- **Tap to Activate**: Tap the screen to trigger the Omnitrix activation sequence
- **Activation Animation**: Full-screen flash animation with expanding rings and glowing core
- **Haptic Feedback**: Click haptics for dial rotation, success haptic for activation
- **Sound Support**: Audio playback for activation (add your own sound files)
- **SF Symbols Fallback**: Graceful fallback icons when custom silhouettes are not available

## Project Structure

```
OmniWatch/
├── OmniWatch Watch App/
│   ├── OmniWatchApp.swift           # App entry point
│   ├── ContentView.swift            # Main view controller
│   ├── Alien.swift                  # Data model for aliens
│   ├── OmnitrixDialView.swift       # Rotating dial UI
│   ├── ActivationAnimationView.swift # Activation animation
│   ├── SoundManager.swift           # Audio playback
│   ├── HapticManager.swift          # Haptic feedback
│   ├── Assets.xcassets/             # Colors and image assets
│   └── Preview Content/
└── OmniWatch.xcodeproj/
```

## Included Aliens

1. Heatblast (fire alien)
2. Wildmutt (bestial alien)
3. Diamondhead (crystal alien)
4. XLR8 (speed alien)
5. Grey Matter (intelligence alien)
6. Four Arms (strength alien)
7. Stinkfly (insectoid alien)
8. Ripjaws (aquatic alien)
9. Upgrade (techno-organic alien)
10. Ghostfreak (ghost alien)

## Setup Instructions

### 1. Open in Xcode

Open `OmniWatch.xcodeproj` in Xcode 15.0 or later.

### 2. Add Alien Silhouettes (Optional)

If you have a GIF with alien silhouettes, use the extraction script:

```bash
cd Scripts
./extract_silhouettes.sh /path/to/your/omnitrix.gif
```

Then add the generated PNG files to `Assets.xcassets`:
- `alien_01.png` through `alien_10.png` (1x)
- `alien_01@2x.png` through `alien_10@2x.png` (2x)
- `alien_01@3x.png` through `alien_10@3x.png` (3x)

### 3. Add Activation Sound (Optional)

Add an MP3 file named `activate.mp3` to the `OmniWatch Watch App` folder.

### 4. Build and Run

Select a watchOS simulator or connected Apple Watch and run the app.

## Asset Extraction

### Prerequisites

- ffmpeg (for GIF frame extraction)
- ImageMagick (for image processing)

```bash
# macOS
brew install ffmpeg imagemagick
```

### Extracting Silhouettes from GIF

```bash
./Scripts/extract_silhouettes.sh /path/to/omnitrix.gif
```

This will:
1. Extract frames from the GIF
2. Convert to pure black silhouettes
3. Crop to square format
4. Save processed images to `processed_silhouettes/`

## Usage

- **Rotate**: Turn the Digital Crown to cycle through aliens
- **Activate**: Tap the screen to activate the Omnitrix
- **Exit Activation**: The activation animation automatically completes after 2 seconds

## Customization

### Adding New Aliens

1. Add a new entry to `Alien.swift`:
```swift
Alien(name: "New Alien", assetName: "alien_11", color: .newcolor)
```

2. Add a new color to `AlienColor` enum if needed

3. Add corresponding image assets

### Changing Colors

Edit the color assets in `Assets.xcassets`:
- `OmniGreen` - Main Omnitrix green
- `OmniDarkGreen` - Darker shade for ring segments
- Individual alien colors (OmniOrange, OmniBlue, etc.)

## Requirements

- watchOS 10.0+
- Xcode 15.0+
- Swift 5.9+

## License

This is a fan project inspired by Ben 10. All rights to Ben 10 and the Omnitrix belong to Cartoon Network.
