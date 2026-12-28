import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("audienceBidAdjustments")
        public var audienceBidAdjustments: [Amazon.Ads.Sponsored.Products.CreateAudienceBidAdjustment]?
        @Named("creativeBidAdjustments")
        public var creativeBidAdjustments: [Amazon.Ads.Sponsored.Products.CreateCreativeBidAdjustment]?
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Products.CreatePlacementBidAdjustment]?

        public init(
            audienceBidAdjustments: [Amazon.Ads.Sponsored.Products.CreateAudienceBidAdjustment]? = nil,
            creativeBidAdjustments: [Amazon.Ads.Sponsored.Products.CreateCreativeBidAdjustment]? = nil,
            placementBidAdjustments: [Amazon.Ads.Sponsored.Products.CreatePlacementBidAdjustment]? = nil
        ) {
            self.audienceBidAdjustments = audienceBidAdjustments
            self.creativeBidAdjustments = creativeBidAdjustments
            self.placementBidAdjustments = placementBidAdjustments
        }
    }
}
