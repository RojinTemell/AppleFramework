//
//  AppleFrameworkUIView.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct AppleFrameworkUIView: View {
    @StateObject private var viewmodel = FrameworkViewModel()
    var body: some View {
        NavigationStack{
            ScrollView{
                LazyVGrid(columns:viewmodel.columns ){
                    ForEach(MockData.frameworks){ frame in
                        NavigationLink(value: frame){
                            FrameworkImageWidget(image: frame.imageName, name: frame.name).padding()
                        }

                    }
                }
            }.navigationTitle("Framework")
                .navigationDestination(for: Framework.self){ framework in
                    FrameworkDetailUIView(framework: framework, )



                    //                .sheet(isPresented: $viewmodel.isShowingDetail){
                    //                    FrameworkDetailUIView(framework: viewmodel.selectedFramework ?? MockData.sampleFramework, isShowDetail: $viewmodel.isShowingDetail)
                    //                }
                    //
                }
        }


    }
}

#Preview {
    AppleFrameworkUIView()
}
