//
//  HapticManager.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import WatchKit

class HapticManager {
    static let shared = HapticManager()
    
    private init() {}
    
    func playClick() {
        WKInterfaceDevice.current().play(.click)
    }
    
    func playSuccess() {
        WKInterfaceDevice.current().play(.success)
    }
    
    func playFailure() {
        WKInterfaceDevice.current().play(.failure)
    }
    
    func playStart() {
        WKInterfaceDevice.current().play(.start)
    }
    
    func playStop() {
        WKInterfaceDevice.current().play(.stop)
    }
    
    func playNotification() {
        WKInterfaceDevice.current().play(.notification)
    }
    
    func playDirectionUp() {
        WKInterfaceDevice.current().play(.directionUp)
    }
    
    func playDirectionDown() {
        WKInterfaceDevice.current().play(.directionDown)
    }
}
