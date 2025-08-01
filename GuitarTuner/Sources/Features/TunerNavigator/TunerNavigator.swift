// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

final class TunerNavigator: SimpleNavigator<TunerNavigator.Destination, TunerNavigator.Route, ITunerComponent>, ITunerNavigator {
    enum Destination {
        case tuner(ITunerViewModel)
    }
    
    enum Route: INavigatable { }
    
    override func start() {
        showTuner()
    }
    
    override func getPresentation(from destination: Destination) -> any IPresentable {
        switch destination {
        case .tuner(let tunerViewModel):
            component.tunerViewController(with: tunerViewModel)
        }
    }
}

private extension TunerNavigator {
    func showTuner() {
        let vm = component.tunerViewModel
        set(root: .tuner(vm), animated: false)
    }
}
