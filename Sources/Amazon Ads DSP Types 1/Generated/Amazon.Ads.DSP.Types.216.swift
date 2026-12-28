public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LearnMoreVideoCallToActionSettings: Hashable, Sendable, JSON.Coded {
        public var position: Amazon.Ads.DSP.LearnMoreVideoCallToActionSettings.Position
        public var url: String

        public init(position: Amazon.Ads.DSP.LearnMoreVideoCallToActionSettings.Position, url: String) {
            self.position = position
            self.url = url
        }
    }
}

extension Amazon.Ads.DSP.LearnMoreVideoCallToActionSettings.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "MINIMAL": .minimal
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .minimal: "MINIMAL"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.LearnMoreVideoCallToActionSettings {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case minimal
        case right
        case other(String)
    }
}
