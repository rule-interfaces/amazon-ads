public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionStateFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVED": .archived
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "ARCHIVED"
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case enabled
        case paused
        case other(String)
    }
}
