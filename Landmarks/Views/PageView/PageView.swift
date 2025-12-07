//
//  PageView.swift
//  Landmarks
//
//  Created by Yuvan Dhanapal on 2/9/25.
//

import SwiftUI

struct PageView<Page: View>: View {
    var pages: Array<Page>
    @State private var currentPage = 0
    @Environment(ModelData.self) var modelData
    
    var body: some View {
        VStack{
            ZStack (alignment: .bottomTrailing) {
                PageViewController(pages: pages, currentPage: $currentPage)
                if(!modelData.profile.advancedAccessibility && modelData.profile.prettyText) {
                    PageControl(numberOfPages: pages.count, currentPage: $currentPage)
                        .frame(width: CGFloat(pages.count * 18))
                        .padding(.trailing)
                }
            }
            if (modelData.profile.advancedAccessibility) {
                HStack {
                    Button{
                        if currentPage == 0 {
                            currentPage = (pages.count - 1)
                        } else {
                            currentPage -= 1
                        }
                    } label: {
                        Label("Left Arrow Page Change", systemImage: "arrow.left")
                            .labelStyle(.iconOnly)
                            .foregroundStyle(.tint)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    if(modelData.profile.prettyText) {
                        ForEach(0 ... (pages.count - 1), id: \.self){ index in
                            Button {
                                currentPage = index
                            } label: {
                                Label("Change Page to \(index)", systemImage: (currentPage == index ? "circle.fill" : "circle"))
                                    .labelStyle(.iconOnly)
                            }
                        }
                    } else {
                        Text("Current Page: \(currentPage + 1)")
                    }
                    
                    Spacer()
                    
                    Button{
                        if currentPage == (pages.count - 1) {
                            currentPage = 0
                        } else {
                            currentPage += 1
                        }
                    } label: {
                        Label("Right Arrow Page Change", systemImage: "arrow.right")
                            .labelStyle(.iconOnly)
                            .foregroundStyle(.tint)
                    }
                    .padding(.horizontal)
                }
            }
        }
            .aspectRatio(3 / 2, contentMode: .fit)
    }
}

#Preview {
    PageView(pages: ModelData().featured.map { FeatureCard(landmark: $0) })
        .environment(ModelData())
}
