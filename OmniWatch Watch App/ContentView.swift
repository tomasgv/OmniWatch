//
//  ContentView.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import SwiftUI
import WatchKit

struct ContentView: View {
    @State private var currentIndex: Int = 0
    @State private var dialRotation: Double = 0
    @State private var isActivated: Bool = false
    @State private var isAnimating: Bool = false
    @State private var activationProgress: Double = 0
    
    private let aliens = Alien.allAliens
    private let hapticManager = HapticManager.shared
    private let soundManager = SoundManager.shared
    
    var body: some View {
        ZStack {
            // Background
            Color.black
                .ignoresSafeArea()
            
            // Main dial view
            OmnitrixDialView(
                currentIndex: $currentIndex,
                dialRotation: $dialRotation,
                isActivated: $isActivated,
                aliens: aliens
            )
            .opacity(isActivated ? 0 : 1)
            
            // Activation animation overlay
            ActivationAnimationView(
                isActivated: $isActivated,
                progress: $activationProgress,
                alien: aliens[currentIndex]
            )
            .opacity(isActivated ? 1 : 0)
        }
        .onChange(of: currentIndex) { oldValue, newValue in
            handleIndexChange(from: oldValue, to: newValue)
        }
        .onTapGesture {
            activateOmnitrix()
        }
        .focusable()
        .digitalCrownRotation(
            detent: $dialRotation,
            from: 0,
            through: 360,
            by: 36,
            sensitivity: .low,
            isContinuous: true,
            isHapticFeedbackEnabled: true
        )
        .onChange(of: dialRotation) { _, newRotation in
            updateIndexFromRotation(newRotation)
        }
    }
    
    private func handleIndexChange(from oldValue: Int, to newValue: Int) {
        hapticManager.playClick()
        soundManager.playDialClick()
    }
    
    private func updateIndexFromRotation(_ rotation: Double) {
        let segmentSize = 360.0 / Double(aliens.count)
        var adjustedRotation = rotation.truncatingRemainder(dividingBy: 360)
        if adjustedRotation < 0 {
            adjustedRotation += 360
        }
        
        let newIndex = Int((adjustedRotation + segmentSize / 2) / segmentSize) % aliens.count
        
        if newIndex != currentIndex {
            currentIndex = newIndex
        }
    }
    
    private func activateOmnitrix() {
        guard !isAnimating && !isActivated else { return }
        
        isAnimating = true
        hapticManager.playSuccess()
        soundManager.playActivationSound()
        
        withAnimation(.easeInOut(duration: 0.3)) {
            isActivated = true
        }
        
        withAnimation(.easeInOut(duration: 1.2)) {
            activationProgress = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeInOut(duration: 0.5)) {
                isActivated = false
                activationProgress = 0
            }
            isAnimating = false
        }
    }
}

#Preview {
    ContentView()
}
