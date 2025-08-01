// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import Foundation

@MainActor
protocol ICoordinator: Identifiable {
    var id: UUID { get }
    
    func start()
}
