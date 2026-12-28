import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Amazon.Ads.DSP.ThemeTarget.MatchType

        public init() {
            self.matchType = .productsSimilarToAdvertisedProducts
        }

        private init(matchType: Amazon.Ads.DSP.ThemeTarget.MatchType) {
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.DSP.ThemeTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.ThemeTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productsSimilarToAdvertisedProducts = "PRODUCTS_SIMILAR_TO_ADVERTISED_PRODUCTS"
    }
}
