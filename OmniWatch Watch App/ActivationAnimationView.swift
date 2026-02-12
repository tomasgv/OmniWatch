//
//  ActivationAnimationView.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import SwiftUI

struct ActivationAnimationView: View {
    @Binding var isActivated: Bool
    @Binding var progress: Double
    let alien: Alien
    
    @State private var pulseScale: CGFloat = 1.0
    @State private var ringScale: CGFloat = 0.5
    @State private var flashOpacity: Double = 0
    
    var body: some View {
        GeometryReader { geometry in
            let size = min(geometry.size.width, geometry.size.height)
            
            ZStack {
                // Background flash
                FlashOverlayView(
                    progress: progress,
                    alienColor: Color(alien.color.glowColor)
                )
                
                // Expanding rings
                ForEach(0..<3) { index in
                    ActivationRingView(
                        index: index,
                        progress: progress,
                        alienColor: Color(alien.color.glowColor),
                        size: size
                    )
                }
                
                // Central glow core
                ActivationCoreView(
                    alien: alien,
                    pulseScale: pulseScale,
                    size: size
                )
                
                // Alien name with transformation effect
                ActivationLabelView(
                    alien: alien,
                    progress: progress
                )
            }
        }
        .onAppear {
            startPulseAnimation()
        }
        .onChange(of: isActivated) { _, activated in
            if activated {
                triggerFlash()
            }
        }
    }
    
    private func startPulseAnimation() {
        withAnimation(.easeInOut(duration: 0.3).repeatForever(autoreverses: true)) {
            pulseScale = 1.2
        }
    }
    
    private func triggerFlash() {
        withAnimation(.easeOut(duration: 0.2)) {
            flashOpacity = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation(.easeIn(duration: 0.5)) {
                flashOpacity = 0
            }
        }
    }
}

struct FlashOverlayView: View {
    let progress: Double
    let alienColor: Color
    
    var body: some View {
        RadialGradient(
            gradient: Gradient(colors: [
                alienColor.opacity(1 - progress * 0.5),
                alienColor.opacity(0.3 - progress * 0.3),
                Color.black
            ]),
            center: .center,
            startRadius: 0,
            endRadius: 200
        )
        .ignoresSafeArea()
    }
}

struct ActivationRingView: View {
    let index: Int
    let progress: Double
    let alienColor: Color
    let size: CGFloat
    
    private var ringProgress: Double {
        let offset = Double(index) * 0.15
        let adjustedProgress = progress - offset
        return max(0, min(1, adjustedProgress * 1.5))
    }
    
    private var ringScale: CGFloat {
        0.5 + CGFloat(ringProgress) * 1.5
    }
    
    private var ringOpacity: Double {
        1.0 - ringProgress
    }
    
    var body: some View {
        Circle()
            .stroke(
                alienColor.opacity(ringOpacity),
                lineWidth: 3
            )
            .frame(width: size * ringScale, height: size * ringScale)
            .shadow(color: alienColor.opacity(ringOpacity), radius: 10)
    }
}

struct ActivationCoreView: View {
    let alien: Alien
    let pulseScale: CGFloat
    let size: CGFloat
    
    private var fallbackIcon: String {
        switch alien.color {
        case .heatblast:
            return "flame.fill"
        case .wildmutt:
            return "pawprint.fill"
        case .diamondhead:
            return "diamond.fill"
        case .xlr8:
            return "hare.fill"
        case .greymatter:
            return "brain.head.profile"
        case .fourarms:
            return "figure.arms.open"
        case .stinkfly:
            return "ant.fill"
        case .ripjaws:
            return "fish.fill"
        case .upgrade:
            return "circuitboard.fill"
        case .ghostfreak:
            return "ghost.fill"
        }
    }
    
    var body: some View {
        ZStack {
            // Outer glow
            Circle()
                .fill(Color(alien.color.glowColor).opacity(0.4))
                .frame(width: size * 0.9, height: size * 0.9)
                .blur(radius: 20)
            
            // Middle glow
            Circle()
                .fill(Color(alien.color.glowColor).opacity(0.6))
                .frame(width: size * 0.6, height: size * 0.6)
                .blur(radius: 10)
            
            // Core
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color.white,
                            Color(alien.color.glowColor)
                        ]),
                        center: .center,
                        startRadius: 0,
                        endRadius: size * 0.3
                    )
                )
                .frame(width: size * 0.4, height: size * 0.4)
                .scaleEffect(pulseScale)
            
            // Alien silhouette with fallback
            if UIImage(named: alien.assetName) != nil {
                Image(alien.assetName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: size * 0.35, height: size * 0.35)
                    .foregroundColor(.black)
                    .scaleEffect(pulseScale)
            } else {
                // Fallback SF Symbol
                Image(systemName: fallbackIcon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: size * 0.25, height: size * 0.25)
                    .foregroundColor(.black)
                    .scaleEffect(pulseScale)
            }
        }
    }
}

struct ActivationLabelView: View {
    let alien: Alien
    let progress: Double
    
    private var labelOpacity: Double {
        if progress < 0.3 {
            return progress / 0.3
        } else if progress > 0.7 {
            return 1.0 - (progress - 0.7) / 0.3
        }
        return 1.0
    }
    
    private var labelScale: CGFloat {
        let baseScale: CGFloat = 0.8
        let targetScale: CGFloat = 1.0
        return baseScale + (targetScale - baseScale) * CGFloat(min(1, progress * 2))
    }
    
    var body: some View {
        VStack {
            Spacer()
            
            Text("DNA SELECTED")
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .foregroundColor(Color(alien.color.glowColor))
                .opacity(labelOpacity * 0.7)
            
            Text(alien.name.uppercased())
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(Color(alien.color.glowColor))
                .shadow(color: Color(alien.color.glowColor).opacity(0.8), radius: 10)
                .scaleEffect(labelScale)
                .opacity(labelOpacity)
            
            Spacer()
                .frame(height: 20)
        }
    }
}

#Preview {
    ActivationAnimationView(
        isActivated: .constant(true),
        progress: .constant(0.5),
        alien: Alien.allAliens[0]
    )
}
