import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProductIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]
        @Named("queryTermMatchType")
        public var queryTermMatchType: Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter.QueryTermMatchType

        public init(include: [String], queryTermMatchType: Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter.QueryTermMatchType) {
            self.include = include
            self.queryTermMatchType = queryTermMatchType
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter.QueryTermMatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BROAD_MATCH": .broadMatch
            case "EXACT_MATCH": .exactMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .broadMatch: "BROAD_MATCH"
        case .exactMatch: "EXACT_MATCH"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter {
    public enum QueryTermMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case broadMatch
        case exactMatch
        case other(String)
    }
}
