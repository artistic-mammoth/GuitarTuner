// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import UIKit

class SimpleTabBarNavigator<Tabs: ITabBarNavigatable, Component>: CoordinatorCore<Component>, ITabBarNavigator {
    typealias Root = UITabBarController
    
    var root: Root
    
    init(root: Root, component: Component) {
        self.root = root
        super.init(component: component)
    }
}

extension SimpleTabBarNavigator {
    func present(_ presentation: IPresentable, animated: Bool, completion: (() -> Void)?) {
        root.present(presentation.presentation, animated: animated, completion: completion)
    }
    
    func dismiss(animated: Bool, completion: (() -> Void)?) {
        root.dismiss(animated: animated, completion: completion)
    }
    
    func set(tabs: [(Tabs, AnyINavigator)], animated: Bool) {
        let navigators = tabs.map { $0.1 }
        let views = navigators.compactMap { $0.root as? UIViewController }
        root.setViewControllers(views, animated: animated)
        navigators.forEach {
            store(coordinator: $0)
            $0.start()
        }
    }
    
    func move(to tab: Tabs) {
        root.selectedIndex = tab.id
    }
}
