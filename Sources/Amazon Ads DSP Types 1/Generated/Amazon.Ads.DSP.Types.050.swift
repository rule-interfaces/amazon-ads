import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAmazonViewability: Hashable, Sendable, JSON.Coded {
        @Named("includeUnmeasurableImpressions")
        public var includeUnmeasurableImpressions: Bool?
        @Named("viewabilityTier")
        public var viewabilityTier: Amazon.Ads.DSP.UpdateAmazonViewability.ViewabilityTier?

        public init(includeUnmeasurableImpressions: Bool? = nil, viewabilityTier: Amazon.Ads.DSP.UpdateAmazonViewability.ViewabilityTier? = nil) {
            self.includeUnmeasurableImpressions = includeUnmeasurableImpressions
            self.viewabilityTier = viewabilityTier
        }
    }
}

extension Amazon.Ads.DSP.UpdateAmazonViewability.ViewabilityTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_TIERS": .allTiers
            case "GREATER_THAN_40_PERCENT": .greaterThan40Percent
            case "GREATER_THAN_50_PERCENT": .greaterThan50Percent
            case "GREATER_THAN_60_PERCENT": .greaterThan60Percent
            case "GREATER_THAN_70_PERCENT": .greaterThan70Percent
            case "LESS_THAN_40_PERCENT": .lessThan40Percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allTiers: "ALL_TIERS"
        case .greaterThan40Percent: "GREATER_THAN_40_PERCENT"
        case .greaterThan50Percent: "GREATER_THAN_50_PERCENT"
        case .greaterThan60Percent: "GREATER_THAN_60_PERCENT"
        case .greaterThan70Percent: "GREATER_THAN_70_PERCENT"
        case .lessThan40Percent: "LESS_THAN_40_PERCENT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateAmazonViewability {
    public enum ViewabilityTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allTiers
        case greaterThan40Percent
        case greaterThan50Percent
        case greaterThan60Percent
        case greaterThan70Percent
        case lessThan40Percent
        case other(String)
    }
}
