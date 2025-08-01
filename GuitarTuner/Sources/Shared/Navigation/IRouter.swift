// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

@MainActor
protocol IRouter {
    associatedtype Destination
    associatedtype Root
    
    var root: Root? { get }
    
    func getPresentation(from destination: Destination) -> IPresentable
    
    func push(to destination: Destination, animated: Bool)
    func present(_ destination: Destination, animated: Bool, completion: (() -> Void)?)
    func reset(animated: Bool)
    func dismiss(animated: Bool, completion: (() -> Void)?)
    func set(root destinations: Destination..., animated: Bool)
}
