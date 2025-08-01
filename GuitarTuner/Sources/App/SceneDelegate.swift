// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var root: AnyIWindowNavigator?
    
    override init() {
        super.init()
        registerDependenciesCore()
    }
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        let window = configureWindow(from: scene)
        startRoot(with: window)
    }
}

private extension SceneDelegate {
    func configureWindow(from scene: UIScene) -> UIWindow? {
        guard let windowScene = scene as? UIWindowScene else { return nil }
        
        let frame = windowScene.coordinateSpace.bounds
        let window = UIWindow(frame: frame)
        window.windowScene = windowScene
        
        return window
    }
    
    func startRoot(with window: UIWindow?) {
        root = RootNavigator(
            window: window,
            root: UINavigationController(),
            component: RootComponent()
        )
        
        root?.start()
    }
    
    func registerDependenciesCore() {
        registerProviderFactories()
    }
}
