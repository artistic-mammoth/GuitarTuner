// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

@MainActor
protocol IPresentable {
    var presentation: UIViewController { get }
}

extension UIViewController: IPresentable {
    var presentation: UIViewController {
        self
    }
}
