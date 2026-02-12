//
//  Alien.swift
//  OmniWatch Watch App
//
//  Created by OmniWatch on 2024.
//

import Foundation

struct Alien: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let assetName: String
    let color: AlienColor
    
    static let allAliens: [Alien] = [
        Alien(name: "Heatblast", assetName: "alien_01", color: .heatblast),
        Alien(name: "Wildmutt", assetName: "alien_02", color: .wildmutt),
        Alien(name: "Diamondhead", assetName: "alien_03", color: .diamondhead),
        Alien(name: "XLR8", assetName: "alien_04", color: .xlr8),
        Alien(name: "Grey Matter", assetName: "alien_05", color: .greymatter),
        Alien(name: "Four Arms", assetName: "alien_06", color: .fourarms),
        Alien(name: "Stinkfly", assetName: "alien_07", color: .stinkfly),
        Alien(name: "Ripjaws", assetName: "alien_08", color: .ripjaws),
        Alien(name: "Upgrade", assetName: "alien_09", color: .upgrade),
        Alien(name: "Ghostfreak", assetName: "alien_10", color: .ghostfreak)
    ]
}

enum AlienColor: String, CaseIterable {
    case heatblast
    case wildmutt
    case diamondhead
    case xlr8
    case greymatter
    case fourarms
    case stinkfly
    case ripjaws
    case upgrade
    case ghostfreak
    
    var glowColor: String {
        switch self {
        case .heatblast:
            return "OmniOrange"
        case .wildmutt:
            return "OmniBrown"
        case .diamondhead:
            return "OmniCyan"
        case .xlr8:
            return "OmniBlue"
        case .greymatter:
            return "OmniGrey"
        case .fourarms:
            return "OmniRed"
        case .stinkfly:
            return "OmniGreen"
        case .ripjaws:
            return "OmniTeal"
        case .upgrade:
            return "OmniPurple"
        case .ghostfreak:
            return "OmniWhite"
        }
    }
}
