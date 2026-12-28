import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionUpdate: Hashable, Sendable, JSON.Coded {
        @Named("adExtensionId")
        public var adExtensionId: String
        public var state: Amazon.Ads.Sponsored.Products.AdExtensionUpdate.State?

        public init(adExtensionId: String, state: Amazon.Ads.Sponsored.Products.AdExtensionUpdate.State? = nil) {
            self.adExtensionId = adExtensionId
            self.state = state
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionUpdate.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionUpdate {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}
