import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("audienceBidAdjustments")
        public var audienceBidAdjustments: [Amazon.Ads.Sponsored.Products.AudienceBidAdjustment]?
        @Named("creativeBidAdjustments")
        public var creativeBidAdjustments: [Amazon.Ads.Sponsored.Products.CreativeBidAdjustment]?
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Products.PlacementBidAdjustment]?

        public init(
            audienceBidAdjustments: [Amazon.Ads.Sponsored.Products.AudienceBidAdjustment]? = nil,
            creativeBidAdjustments: [Amazon.Ads.Sponsored.Products.CreativeBidAdjustment]? = nil,
            placementBidAdjustments: [Amazon.Ads.Sponsored.Products.PlacementBidAdjustment]? = nil
        ) {
            self.audienceBidAdjustments = audienceBidAdjustments
            self.creativeBidAdjustments = creativeBidAdjustments
            self.placementBidAdjustments = placementBidAdjustments
        }
    }
}
