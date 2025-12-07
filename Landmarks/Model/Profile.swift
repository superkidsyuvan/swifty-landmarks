//
//  Profile.swift
//  Landmarks
//
//  Created by Yuvan Dhanapal on 2/8/25.
//

import Foundation

struct Profile {
    var username: String
    var prefersNotification: Bool = true
    var seasonalPhoto: Season = Season.winter
    var goalDate: Date = Date()
    var advancedAccessibility: Bool = false
    var prettyText: Bool = true
    
    static let `default` = Profile(username: "john_doe")
    
    enum Season: String, CaseIterable, Identifiable {
        case spring = "🌷"
        case summer = "🌞"
        case autumn = "🍂"
        case winter = "☃️"
        
        var id: String { rawValue }
    }
}
