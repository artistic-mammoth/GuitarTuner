// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

@MainActor
protocol IWindowRouter<Window, Root> {
    associatedtype Window
    associatedtype Root
    
    var window: Window? { get }
    var root: Root? { get }
    
    func set(root presentation: IPresentable, animated: Bool)
}
