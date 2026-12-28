import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertisingDealTargetCreate: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealId")
        public var advertisingDealId: String
        @Named("targetDetails")
        public var targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetDetails
        @Named("targetType")
        public let targetType: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetType

        public init(advertisingDealId: String, targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetDetails) {
            self.advertisingDealId = advertisingDealId
            self.targetDetails = targetDetails
            self.targetType = .brandedKeyword
        }

        private init(
            advertisingDealId: String,
            targetDetails: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetDetails,
            targetType: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetType
        ) {
            self.advertisingDealId = advertisingDealId
            self.targetDetails = targetDetails
            self.targetType = targetType
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate.TargetType {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetDetails: Hashable, Sendable, JSON.Coded {
        @Named("advertisingDealBrandedKeywordTargetDetails")
        public var advertisingDealBrandedKeywordTargetDetails: Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealBrandedKeywordTargetDetails

        public init(advertisingDealBrandedKeywordTargetDetails: Amazon.Ads.Sponsored.Brands.CreateAdvertisingDealBrandedKeywordTargetDetails) {
            self.advertisingDealBrandedKeywordTargetDetails = advertisingDealBrandedKeywordTargetDetails
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate {
    public enum TargetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brandedKeyword = "BRANDED_KEYWORD"
    }
}
