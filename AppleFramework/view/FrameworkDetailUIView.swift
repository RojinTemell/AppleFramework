//
//  FrameworkDetailUIView.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct FrameworkDetailUIView: View {
    let framework :Framework
//    @Binding var isShowDetail:Bool
    var body: some View {
        VStack{
//            XButtonUIView(isShowDetail: $isShowDetail)
            Spacer()
            FrameworkImageWidget(image: framework.imageName, name: framework.name)
            Spacer().frame(height: 16)
            Text(framework.description).padding()
            Spacer()
            Button {
            } label :{
                Label("Learn More",systemImage: "info.circle")
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .buttonBorderShape(.roundedRectangle(radius: 8))
            .controlSize(.extraLarge)
            .font(.title2)
            .bold()

        }
    }
}

#Preview {
    FrameworkDetailUIView(framework: MockData.sampleFramework )
}
