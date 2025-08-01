// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import Foundation
import UIKit

@MainActor
class SimpleNavigator<Destination, Route: INavigatable, Component>: CoordinatorCore<Component>, INavigator {
    typealias Root = UINavigationController
    
    var root: Root?
    
    init(root: Root?, component: Component) {
        self.root = root
        super.init(component: component)
    }
    
    func getPresentation(from destination: Destination) -> IPresentable {
        // TODO: RENAME?
        fatalError()
    }
}

extension SimpleNavigator {
    func push(to destination: Destination, animated: Bool) {
        let presentation = getPresentation(from: destination).presentation
        root?.pushViewController(presentation, animated: true)
    }
    
    func present(_ destination: Destination, animated: Bool, completion: (() -> Void)?) {
        let presentation = getPresentation(from: destination).presentation
        root?.present(presentation, animated: animated, completion: completion)
    }
    
    func reset(animated: Bool) {
        root?.popToRootViewController(animated: animated)
    }
    
    func dismiss(animated: Bool, completion: (() -> Void)?) {
        root?.dismiss(animated: animated, completion: completion)
    }
    
    func set(root destinations: Destination..., animated: Bool) {
        let roots = destinations.map { getPresentation(from: $0).presentation }
        root?.setViewControllers(roots, animated: animated)
    }
}

extension SimpleNavigator {
    func set(route: Route) {
        let navigator = route.navigator
        root = navigator.root as? UINavigationController
        store(coordinator: navigator)
    }
    
    func present(route: Route) {
        let navigator = route.navigator
        guard let view = navigator.root as? UIViewController else { return }
        root?.present(view, animated: true)
        store(coordinator: navigator)
    }
}
