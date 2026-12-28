public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdExtensionAdExtensionTypeFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionTypeFilter.Include]

        public init(include: [Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionTypeFilter.Include]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionTypeFilter.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMPTS": .prompts
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompts: "PROMPTS"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionTypeFilter {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompts
        case video
        case other(String)
    }
}
