import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealBrandedKeywordTargetDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandedKeyword")
        public var brandedKeyword: String

        public init(brandedKeyword: String) {
            self.brandedKeyword = brandedKeyword
        }
    }
}
