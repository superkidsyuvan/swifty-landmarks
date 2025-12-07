//
//  LandmarkDetail.swift
//  Landmarks
//
//  Created by Yuvan Dhanapal on 2/2/25.
//

import SwiftUI

struct LandmarkDetail: View {
    @Environment(ModelData.self) var modelData
    var landmark: Landmark
    
    var landmarkIndex: Int {
        modelData.landmarks.firstIndex(where: {$0.id == landmark.id})!
    }
    
    var body: some View {
        @Bindable var modelData = modelData
        
        ScrollView {
            VStack {
                MapView(coordinate: landmark.locationCoordinate)
                    .frame(height: 300)
                
                CircleImage(image: landmark.image)
                    .offset(y: -130)
                    .padding(.bottom, -130)
                
                VStack(alignment: .leading) {
                    HStack {
                        Image(systemName: (landmark.customIconName ?? "globe"))
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        
                        Text(landmark.name)
                            .font(.title)
                        
                        Spacer()
                        
                        FavoriteButton(isSet: $modelData.landmarks[landmarkIndex].isFavorite)
                    }
                    .padding(.horizontal)
                    
                    HStack{
                        Text(landmark.park)
                        Spacer()
                        Text(landmark.state)
                    }
                    .padding(.horizontal)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    
                    Divider()
                    
                    VStack(alignment: .leading){
                        Text("About \(landmark.name)")
                            .font(.title2)
                        
                        HStack {
                            Text(landmark.description)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(landmark.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    LandmarkDetail(landmark: ModelData().landmarks[0])
}
