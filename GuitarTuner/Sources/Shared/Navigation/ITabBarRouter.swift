// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

@MainActor
protocol ITabBarRouter {
    associatedtype Tabs: ITabBarNavigatable
    associatedtype Root
    
    var root: Root { get }
    
    func present(_ presentation: IPresentable, animated: Bool, completion: (() -> Void)?)
    func dismiss(animated: Bool, completion: (() -> Void)?)
    func set(tabs: [(Tabs, AnyINavigator)], animated: Bool)
    func move(to tab: Tabs)
}
