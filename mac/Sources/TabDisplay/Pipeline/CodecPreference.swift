import Foundation

enum CodecPreference: String, CaseIterable {
    case auto = "Auto"
    case h264 = "H.264"
    case hevc = "HEVC"

    func resolve(mask: UInt32, refresh: Double,
                 autoOverride: String? = ProcessInfo.processInfo.environment["TD_CODEC"]) -> CodecChoice {
        let hasH264 = mask & UInt32(CodecMask.h264) != 0
        let hasHEVC = mask & UInt32(CodecMask.hevc) != 0

        switch self {
        case .h264: return hasH264 || !hasHEVC ? .h264 : .hevc
        case .hevc: return hasHEVC ? .hevc : .h264
        case .auto:
            switch autoOverride {
            case "hevc": return hasHEVC ? .hevc : .h264
            case "h264": return hasH264 ? .h264 : .hevc
            default: return (hasH264 && refresh < 61) || !hasHEVC ? .h264 : .hevc
            }
        }
    }
}
