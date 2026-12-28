import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Amazon.Ads.DSP.CreateThemeTarget.MatchType

        public init() {
            self.matchType = .productsSimilarToAdvertisedProducts
        }

        private init(matchType: Amazon.Ads.DSP.CreateThemeTarget.MatchType) {
            self.matchType = matchType
        }
    }
}

extension Amazon.Ads.DSP.CreateThemeTarget.MatchType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.CreateThemeTarget {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productsSimilarToAdvertisedProducts = "PRODUCTS_SIMILAR_TO_ADVERTISED_PRODUCTS"
    }
}
