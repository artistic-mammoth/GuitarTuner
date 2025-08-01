

import NeedleFoundation
import SwiftUI
import UIKit

// swiftlint:disable unused_declaration
private let needleDependenciesHash : String? = nil

// MARK: - Traversal Helpers

private func parent1(_ component: NeedleFoundation.Scope) -> NeedleFoundation.Scope {
    return component.parent
}

// MARK: - Providers

#if !NEEDLE_DYNAMIC

private class TunerDependency617d966e0f0624f2db5bProvider: TunerDependency {


    init() {

    }
}
/// ^->RootComponent->TunerComponent
private func factory3efc7a8b43bd4a38903be3b0c44298fc1c149afb(_ component: NeedleFoundation.Scope) -> AnyObject {
    return TunerDependency617d966e0f0624f2db5bProvider()
}

#else
extension RootComponent: NeedleFoundation.Registration {
    public func registerItems() {


    }
}
extension TunerComponent: NeedleFoundation.Registration {
    public func registerItems() {

    }
}


#endif

private func factoryEmptyDependencyProvider(_ component: NeedleFoundation.Scope) -> AnyObject {
    return EmptyDependencyProvider(component: component)
}

// MARK: - Registration
private func registerProviderFactory(_ componentPath: String, _ factory: @escaping (NeedleFoundation.Scope) -> AnyObject) {
    __DependencyProviderRegistry.instance.registerDependencyProviderFactory(for: componentPath, factory)
}

#if !NEEDLE_DYNAMIC

@inline(never) private func register1() {
    registerProviderFactory("^->RootComponent", factoryEmptyDependencyProvider)
    registerProviderFactory("^->RootComponent->TunerComponent", factory3efc7a8b43bd4a38903be3b0c44298fc1c149afb)
}
#endif

public func registerProviderFactories() {
#if !NEEDLE_DYNAMIC
    register1()
#endif
}
