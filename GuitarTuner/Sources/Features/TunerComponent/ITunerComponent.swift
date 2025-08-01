// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

protocol ITunerComponent {
    var tunerViewModel: ITunerViewModel { get }
    
    @MainActor
    func tunerViewController(with viewModel: ITunerViewModel) -> TunerViewController
    
    @MainActor
    func tunerNavigator<Root: UINavigationController>(root: Root?) -> any ITunerNavigator
}
