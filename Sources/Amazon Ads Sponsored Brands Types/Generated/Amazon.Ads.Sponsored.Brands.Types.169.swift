import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("audienceBidAdjustments")
        public var audienceBidAdjustments: [Amazon.Ads.Sponsored.Brands.CreateAudienceBidAdjustment]?
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment]?
        @Named("shopperSegmentBidAdjustments")
        public var shopperSegmentBidAdjustments: [JSON]?

        public init(
            audienceBidAdjustments: [Amazon.Ads.Sponsored.Brands.CreateAudienceBidAdjustment]? = nil,
            placementBidAdjustments: [Amazon.Ads.Sponsored.Brands.CreatePlacementBidAdjustment]? = nil,
            shopperSegmentBidAdjustments: [JSON]? = nil
        ) {
            self.audienceBidAdjustments = audienceBidAdjustments
            self.placementBidAdjustments = placementBidAdjustments
            self.shopperSegmentBidAdjustments = shopperSegmentBidAdjustments
        }
    }
}
