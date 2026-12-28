import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAdFormatTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoAdFormat")
        public var videoAdFormat: Amazon.Ads.DSP.VideoAdFormatTarget.VideoAdFormat

        public init(videoAdFormat: Amazon.Ads.DSP.VideoAdFormatTarget.VideoAdFormat) {
            self.videoAdFormat = videoAdFormat
        }
    }
}

extension Amazon.Ads.DSP.VideoAdFormatTarget.VideoAdFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_EPISODE_PLAYER": .fullEpisodePlayer
            case "INSTREAM": .instream
            case "OUTSTREAM": .outstream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullEpisodePlayer: "FULL_EPISODE_PLAYER"
        case .instream: "INSTREAM"
        case .outstream: "OUTSTREAM"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.VideoAdFormatTarget {
    public enum VideoAdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullEpisodePlayer
        case instream
        case outstream
        case other(String)
    }
}
