import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("audienceBidAdjustments")
        public var audienceBidAdjustments: [Amazon.Ads.Sponsored.Brands.AudienceBidAdjustment]?
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Brands.PlacementBidAdjustment]?
        @Named("shopperSegmentBidAdjustments")
        public var shopperSegmentBidAdjustments: [Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment]?

        public init(
            audienceBidAdjustments: [Amazon.Ads.Sponsored.Brands.AudienceBidAdjustment]? = nil,
            placementBidAdjustments: [Amazon.Ads.Sponsored.Brands.PlacementBidAdjustment]? = nil,
            shopperSegmentBidAdjustments: [Amazon.Ads.Sponsored.Brands.ShopperSegmentBidAdjustment]? = nil
        ) {
            self.audienceBidAdjustments = audienceBidAdjustments
            self.placementBidAdjustments = placementBidAdjustments
            self.shopperSegmentBidAdjustments = shopperSegmentBidAdjustments
        }
    }
}
