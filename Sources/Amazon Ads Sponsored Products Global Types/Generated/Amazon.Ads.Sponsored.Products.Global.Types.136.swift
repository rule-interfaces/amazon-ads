import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Products.Global.PlacementBidAdjustment]?

        public init(placementBidAdjustments: [Amazon.Ads.Sponsored.Products.Global.PlacementBidAdjustment]? = nil) {
            self.placementBidAdjustments = placementBidAdjustments
        }
    }
}
