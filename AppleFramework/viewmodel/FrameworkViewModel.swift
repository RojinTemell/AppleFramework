//
//  FrameworkViewModel.swift
//  AppleFramework
//
//  Created by rojin on 7.04.2026.
//

import SwiftUI
import Combine

final class FrameworkViewModel :ObservableObject{

    let columns  = [GridItem(.adaptive(minimum: 100), spacing: 8)]
    @Published  var isShowingDetail = false

    var selectedFramework :Framework? {

        //(didset) değişkenin değeri değiştikten hemen sonra çalışan
        didSet {
            isShowingDetail = true
        }
    }


}

