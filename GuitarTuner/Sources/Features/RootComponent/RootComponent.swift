// Copyright (C) 2025 Mikhaylov Aleksandr <github:artistic-mammoth>
// Created for GuitarTuner

import NeedleFoundation

final class RootComponent: BootstrapComponent, IRootComponent {
    var tunerComponent: ITunerComponent {
        TunerComponent(parent: self)
    }
}
