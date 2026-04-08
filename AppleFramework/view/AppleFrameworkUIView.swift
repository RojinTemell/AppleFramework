//
//  AppleFrameworkUIView.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct AppleFrameworkUIView: View {
    @StateObject private var viewmodel = FrameworkViewModel()
    @State private var isGridView = true
    var body: some View {
        NavigationStack{
            Group{
                if isGridView {
                    ScrollView{
                        LazyVGrid(columns: viewmodel.columns){
                            ForEach(MockData.frameworks){ framework in
                                NavigationLink(value: framework){
                                    FrameworkImageWidget(framework: framework).padding()
                                }

                            }

                        }
                    }
                } else {
                    List{
                        ForEach(MockData.frameworks){ framework in
                            NavigationLink(value: framework) {
                                FrameworkHImageWidget(framework: framework)
                            }

                        }

                    }
                }

            }
            .navigationTitle("Framework")
            .toolbar( ){
                ToolbarItem(placement: .navigationBarTrailing){
                    Button {
                        isGridView.toggle()
                    } label: {
                        Image(systemName: isGridView ? "list.bullet" : "square.grid.2x2")
                    }
                }
            }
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
