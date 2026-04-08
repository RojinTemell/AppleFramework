//
//  FrameworkDetailUIView.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct FrameworkDetailUIView: View {
    let framework :Framework
    @State private var  isLearnMore = false

    var body: some View {
        VStack{
//            XButtonUIView(isShowDetail: $isShowDetail)
            Spacer()
            FrameworkImageWidget(framework: framework)
            Spacer().frame(height: 16)
            Text(framework.description).padding()
            Spacer()
            Button {
                isLearnMore = true
            } label :{
                Label("Learn More",systemImage: "info.circle")
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .buttonBorderShape(.roundedRectangle(radius: 8))
            .controlSize(.extraLarge)
            .font(.title2)
            .bold()
        }.sheet(isPresented: $isLearnMore, content:{
            SafariView(url: (URL(string: framework.urlString ) ?? URL(string: "www.apple.com"))!)
        } )
//        fullscreencover kullanabilirdin sheet yerine 
    }
}

#Preview {
    FrameworkDetailUIView(framework: MockData.sampleFramework )
}
