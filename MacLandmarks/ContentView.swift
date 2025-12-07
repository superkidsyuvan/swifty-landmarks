//
//  ContentView.swift
//  MacLandmarks
//
//  Created by Yuvan Dhanapal on 3/19/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        LandmarkList()
            .frame(minWidth: 700, minHeight: 300)
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
