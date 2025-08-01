// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

final class RootNavigator: SimpleWindowNavigator<RootNavigator.Route, IRootComponent> {
    enum Route: INavigatable {
        case tuner(any ITunerNavigator)
    }
    
    override func start() {
        super.start()
        openTunerNavigator()
    }
}

private extension RootNavigator {
    func openTunerNavigator() {
        let tunerNavigator = component
            .tunerComponent
            .tunerNavigator(root: self.root)
        
        set(route: .tuner(tunerNavigator))
        tunerNavigator.start()
    }
}
