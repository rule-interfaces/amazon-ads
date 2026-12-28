import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopperSegmentBidAdjustment: Hashable, Sendable, JSON.Coded {
        public var percentage: Int32
        @Named("shopperSegment")
        public let shopperSegment: Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment.ShopperSegment

        public init(percentage: Int32) {
            self.percentage = percentage
            self.shopperSegment = .newToBrand
        }

        private init(percentage: Int32, shopperSegment: Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment.ShopperSegment) {
            self.percentage = percentage
            self.shopperSegment = shopperSegment
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment.ShopperSegment {
    public var description: String { rawValue }
}

extension Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment {
    public enum ShopperSegment: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newToBrand = "NEW_TO_BRAND"
    }
}
