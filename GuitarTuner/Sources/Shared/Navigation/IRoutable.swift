// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

@MainActor
protocol IRoutable {
    associatedtype Route: INavigatable
    
    func set(route: Route)
    func present(route: Route)
}
