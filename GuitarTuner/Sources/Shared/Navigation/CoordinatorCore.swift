// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import Foundation

@MainActor
class CoordinatorCore<Component> {
    let id: UUID = UUID()
    private(set) var childrens: [UUID: Any] = [:]
    
    let component: Component
    
    init(component: Component) {
        self.component = component
        self.bootstrap()
    }
    
    func bootstrap() { }
    func start() { }
}

extension CoordinatorCore {
    func store(coordinator: any ICoordinator) {
        if childrens[coordinator.id] == nil {
            childrens[coordinator.id] = coordinator
        }
    }
    
    func free(coordinator: any ICoordinator) {
        if childrens[coordinator.id] != nil {
            childrens[coordinator.id] = nil
        }
    }
    
    func reset() {
        childrens = [:]
    }
    
    func withStore(completion: @escaping (() -> any ICoordinator)) {
        store(coordinator: completion())
    }
    
    func close(completion: @escaping (() -> any ICoordinator)) {
        free(coordinator: completion())
    }
}
