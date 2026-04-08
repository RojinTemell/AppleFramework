//
//  FrameworkImageWidget.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct FrameworkImageWidget: View {
    var framework :Framework

    var body: some View {
        VStack{
            Image(framework.imageName)
                .resizable()
                .frame(width: 80,height: 80)
                .aspectRatio(contentMode: .fit)
                .cornerRadius(8)
            Text( framework.name)
                .font(.title2)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.7)
        }
    }
}

#Preview {
    FrameworkImageWidget(framework: MockData.sampleFramework)
}
