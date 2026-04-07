//
//  XButtonUIView.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI

struct XButtonUIView: View {
    @Binding var  isShowDetail :Bool
    var body: some View {
        HStack{
            Spacer()
            Button{
                isShowDetail = false

            } label:{
                Image(systemName: "xmark")
                    .resizable()
                    .foregroundColor(Color(.white))
                    .imageScale(.large)
                    .frame(width: 20,height: 20)

            }
        }.padding()
    }
}

#Preview {
    XButtonUIView(isShowDetail: .constant(false))
}
