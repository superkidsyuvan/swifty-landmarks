//
//  NotificationView.swift
//  WatchLandmarks Watch App
//
//  Created by Yuvan Dhanapal on 3/19/25.
//

import SwiftUI

struct NotificationView: View {
    var title: String?
    var message: String?
    var landmark: Landmark?
    
    var body: some View {
        if let landmark {
            CircleImage(image: landmark.image.resizable())
                .scaledToFit()
        }
        
        Text(title ?? "Unknown Landmark")
            .font(.headline)
        
        Divider()
        
        Text(message ?? "You are within 5 miles of one of you favorite landmarks")
            .font(.caption)
    }
}

#Preview ("Empty") {
    NotificationView()
}

#Preview ("Filled") {
    NotificationView(
        title: "Turtle Rock",
        message: "You are within 5 miles of Turtle Rock!",
        landmark: ModelData().landmarks[0]
    )
}
