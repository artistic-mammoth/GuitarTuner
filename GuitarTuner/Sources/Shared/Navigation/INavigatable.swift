// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

@MainActor
protocol INavigatable { }

// TODO: REPLACE AS CasePathable
// TODO: Make safe
extension INavigatable {
    var navigator: AnyINavigator {
        let mirror = Mirror(reflecting: self)
        if let associatedValue = mirror.children.first?.value as? AnyINavigator {
            return associatedValue
        }
        fatalError("No Navigation found in case")
    }
}
