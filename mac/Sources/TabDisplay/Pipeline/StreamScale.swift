enum StreamScale: String, CaseIterable {
    case native = "Native"
    case heightOnly = "90% height"
    case ninety = "90%"
    case eighty = "80%"
    case threeQuarters = "75%"
    case fiveEighths = "62.5%"
    case half = "50%"

    private var factor: Double {
        switch self {
        case .native: return 1
        case .heightOnly, .ninety: return 0.9
        case .eighty: return 0.8
        case .threeQuarters: return 0.75
        case .fiveEighths: return 0.625
        case .half: return 0.5
        }
    }

    var preservesAspectRatio: Bool { self != .heightOnly }

    func size(for panel: (w: Int, h: Int)) -> (w: Int, h: Int) {
        // NV12 requires even dimensions. Round each axis to the nearest pair of pixels.
        func even(_ pixels: Int, _ scale: Double) -> Int { max(2, Int((Double(pixels) * scale / 2).rounded()) * 2) }
        return (even(panel.w, preservesAspectRatio ? factor : 1), even(panel.h, factor))
    }
}
