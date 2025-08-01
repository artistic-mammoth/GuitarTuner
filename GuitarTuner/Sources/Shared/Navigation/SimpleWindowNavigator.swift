// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import Foundation
import UIKit

class SimpleWindowNavigator<Route: INavigatable, Component>: CoordinatorCore<Component>, IWindowNavigator {
    typealias Window = UIWindow
    typealias Root = UINavigationController
    
    var window: Window?
    var root: Root?
    
    init(window: Window?, root: Root?, component: Component) {
        debugLine()
        self.window = window
        self.root = root
        super.init(component: component)
    }
    
    deinit {
        debugLine()
    }
    
    override func start() {
        window?.makeKeyAndVisible()
    }
    
    func set(route: Route) {
        let navigator = route.navigator
        guard let view = navigator.root as? UIViewController else { return }
        set(root: view, animated: true)
        store(coordinator: navigator)
    }
    
    func present(route: Route) {
        set(route: route)
    }
    
    func set(root presentation: IPresentable, animated: Bool) {
        if let navigation = presentation as? UINavigationController {
            root = navigation
        } else {
            root = nil
        }
        
        window?.rootViewController = root
    }
}
