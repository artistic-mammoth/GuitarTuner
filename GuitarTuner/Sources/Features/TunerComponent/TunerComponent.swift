// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import NeedleFoundation
import UIKit

final class TunerComponent: Component<TunerDependency>, ITunerComponent {
    
    @MainActor
    var tunerViewModel: ITunerViewModel {
        TunerViewModel()
    }
    
    @MainActor
    func tunerViewController(with viewModel: ITunerViewModel) -> TunerViewController {
        TunerViewController(
            viewModel: viewModel
        )
    }
    
    @MainActor
    func tunerNavigator<Root: UINavigationController>(root: Root?) -> any ITunerNavigator {
        TunerNavigator(root: root, component: self)
    }
}
