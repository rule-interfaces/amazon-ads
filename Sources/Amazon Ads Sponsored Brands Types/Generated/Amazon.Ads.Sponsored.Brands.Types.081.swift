import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealTarget: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealId")
        public var advertisingDealId: String
        @Named("advertisingDealTargetId")
        public var advertisingDealTargetId: String
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetDetails
        @Named("targetType")
        public let targetType: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetType

        public init(advertisingDealId: String, advertisingDealTargetId: String, targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetDetails) {
            self.advertisingDealId = advertisingDealId
            self.advertisingDealTargetId = advertisingDealTargetId
            self.targetDetails = targetDetails
            self.targetType = .brandedKeyword
        }

        private init(
            advertisingDealId: String,
            advertisingDealTargetId: String,
            targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetDetails,
            targetType: Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetType
        ) {
            self.advertisingDealId = advertisingDealId
            self.advertisingDealTargetId = advertisingDealTargetId
            self.targetDetails = targetDetails
            self.targetType = targetType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget.TargetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetDetails: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealBrandedKeywordTargetDetails")
        public var advertisingDealBrandedKeywordTargetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealBrandedKeywordTargetDetails

        public init(advertisingDealBrandedKeywordTargetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealBrandedKeywordTargetDetails) {
            self.advertisingDealBrandedKeywordTargetDetails = advertisingDealBrandedKeywordTargetDetails
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTarget {
    public enum TargetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brandedKeyword = "BRANDED_KEYWORD"
    }
}
