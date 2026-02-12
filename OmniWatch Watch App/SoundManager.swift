//
//  SoundManager.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import AVFoundation
import WatchKit

class SoundManager: ObservableObject {
    static let shared = SoundManager()
    
    private var audioPlayer: AVAudioPlayer?
    private var activationPlayer: AVAudioPlayer?
    
    private init() {
        setupAudioSession()
    }
    
    private func setupAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }
    
    func playActivationSound() {
        guard let url = Bundle.main.url(forResource: "activate", withExtension: "mp3") else {
            print("Activation sound file not found")
            return
        }
        
        do {
            activationPlayer = try AVAudioPlayer(contentsOf: url)
            activationPlayer?.volume = 1.0
            activationPlayer?.play()
        } catch {
            print("Failed to play activation sound: \(error)")
        }
    }
    
    func playDialClick() {
        let systemSoundID: UInt32 = 1104
        AudioServicesPlaySystemSound(systemSoundID)
    }
}
