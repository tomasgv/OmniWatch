//
//  OmnitrixDialView.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import SwiftUI

struct OmnitrixDialView: View {
    @Binding var currentIndex: Int
    @Binding var dialRotation: Double
    @Binding var isActivated: Bool
    let aliens: [Alien]
    
    @State private var glowIntensity: Double = 0.5
    
    var body: some View {
        GeometryReader { geometry in
            let size = min(geometry.size.width, geometry.size.height)
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            
            ZStack {
                // Outer ring (the green bezel)
                OmnitrixRingView(size: size)
                
                // Rotating dial face
                ZStack {
                    // Inner black face
                    Circle()
                        .fill(Color.black)
                        .frame(width: size * 0.75, height: size * 0.75)
                        .shadow(color: Color("OmniGreen").opacity(0.3), radius: 5, x: 0, y: 0)
                    
                    // Hourglass pattern
                    OmnitrixHourglassView(size: size * 0.75)
                    
                    // Alien silhouette display
                    AlienSilhouetteView(
                        alien: aliens[currentIndex],
                        size: size * 0.5,
                        glowIntensity: glowIntensity
                    )
                }
                .rotationEffect(.degrees(dialRotation))
                
                // Selection indicator
                SelectionIndicatorView(size: size)
                
                // Alien name label
                VStack {
                    Spacer()
                    Text(aliens[currentIndex].name)
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundColor(Color("OmniGreen"))
                        .shadow(color: Color("OmniGreen").opacity(glowIntensity), radius: 5)
                        .padding(.bottom, 8)
                }
            }
        }
        .onAppear {
            startGlowAnimation()
        }
    }
    
    private func startGlowAnimation() {
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            glowIntensity = 1.0
        }
    }
}

struct OmnitrixRingView: View {
    let size: CGFloat
    
    var body: some View {
        ZStack {
            // Outer green ring
            Circle()
                .stroke(Color("OmniGreen"), lineWidth: 8)
                .frame(width: size, height: size)
                .shadow(color: Color("OmniGreen").opacity(0.6), radius: 8)
            
            // Ring segments for visual texture
            ForEach(0..<12) { index in
                RingSegmentView(
                    index: index,
                    totalSegments: 12,
                    size: size
                )
            }
        }
    }
}

struct RingSegmentView: View {
    let index: Int
    let totalSegments: Int
    let size: CGFloat
    
    var body: some View {
        let angle = Double(index) * (360.0 / Double(totalSegments))
        let segmentAngle = 360.0 / Double(totalSegments)
        
        ArcShape(startAngle: angle - segmentAngle * 0.3, endAngle: angle + segmentAngle * 0.3)
            .stroke(Color("OmniDarkGreen"), lineWidth: 3)
            .frame(width: size * 0.95, height: size * 0.95)
    }
}

struct OmnitrixHourglassView: View {
    let size: CGFloat
    
    var body: some View {
        ZStack {
            // Top half of hourglass
            HourglassHalfShape(isTop: true)
                .fill(Color("OmniGreen").opacity(0.3))
                .frame(width: size * 0.6, height: size * 0.3)
                .offset(y: -size * 0.12)
            
            // Bottom half of hourglass
            HourglassHalfShape(isTop: false)
                .fill(Color("OmniGreen").opacity(0.3))
                .frame(width: size * 0.6, height: size * 0.3)
                .offset(y: size * 0.12)
            
            // Center line
            Rectangle()
                .fill(Color("OmniGreen"))
                .frame(width: size * 0.6, height: 2)
        }
    }
}

struct HourglassHalfShape: Shape {
    let isTop: Bool
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height
        
        if isTop {
            path.move(to: CGPoint(x: 0, y: height))
            path.addLine(to: CGPoint(x: width * 0.15, y: 0))
            path.addLine(to: CGPoint(x: width * 0.85, y: 0))
            path.addLine(to: CGPoint(x: width, y: height))
            path.closeSubpath()
        } else {
            path.move(to: CGPoint(x: 0, y: 0))
            path.addLine(to: CGPoint(x: width * 0.15, y: height))
            path.addLine(to: CGPoint(x: width * 0.85, y: height))
            path.addLine(to: CGPoint(x: width, y: 0))
            path.closeSubpath()
        }
        
        return path
    }
}

struct ArcShape: Shape {
    let startAngle: Double
    let endAngle: Double
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        
        path.addArc(
            center: center,
            radius: radius,
            startAngle: .degrees(startAngle - 90),
            endAngle: .degrees(endAngle - 90),
            clockwise: false
        )
        
        return path
    }
}

struct AlienSilhouetteView: View {
    let alien: Alien
    let size: CGFloat
    let glowIntensity: Double
    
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
            // Glow effect behind silhouette
            Circle()
                .fill(Color(alien.color.glowColor).opacity(0.3))
                .frame(width: size * 1.2, height: size * 1.2)
                .blur(radius: 10)
                .opacity(glowIntensity)
            
            // Silhouette image with fallback
            if UIImage(named: alien.assetName) != nil {
                Image(alien.assetName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: size, height: size)
                    .foregroundColor(Color(alien.color.glowColor))
            } else {
                // Fallback SF Symbol
                Image(systemName: fallbackIcon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: size * 0.6, height: size * 0.6)
                    .foregroundColor(Color(alien.color.glowColor))
            }
        }
        .shadow(
            color: Color(alien.color.glowColor).opacity(glowIntensity),
            radius: 8,
            x: 0,
            y: 0
        )
    }
}

struct SelectionIndicatorView: View {
    let size: CGFloat
    
    var body: some View {
        // Triangle indicator at top
        Triangle()
            .fill(Color("OmniGreen"))
            .frame(width: 12, height: 10)
            .offset(y: -size * 0.42)
            .shadow(color: Color("OmniGreen").opacity(0.8), radius: 5)
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

#Preview {
    OmnitrixDialView(
        currentIndex: .constant(0),
        dialRotation: .constant(0),
        isActivated: .constant(false),
        aliens: Alien.allAliens
    )
}
