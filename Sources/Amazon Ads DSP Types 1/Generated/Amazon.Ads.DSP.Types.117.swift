import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSafetyTierTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyTier")
        public var brandSafetyTier: Amazon.Ads.DSP.BrandSafetyTierTarget.BrandSafetyTier

        public init(brandSafetyTier: Amazon.Ads.DSP.BrandSafetyTierTarget.BrandSafetyTier) {
            self.brandSafetyTier = brandSafetyTier
        }
    }
}

extension Amazon.Ads.DSP.BrandSafetyTierTarget.BrandSafetyTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPANDED": .expanded
            case "RESTRICTIVE": .restrictive
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expanded: "EXPANDED"
        case .restrictive: "RESTRICTIVE"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.BrandSafetyTierTarget {
    public enum BrandSafetyTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expanded
        case restrictive
        case standard
        case other(String)
    }
}
