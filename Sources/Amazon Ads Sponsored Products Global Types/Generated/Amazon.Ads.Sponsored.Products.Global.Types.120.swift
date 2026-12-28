import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBidAdjustments: Hashable, Sendable, JSON.Coded {
        @Named("placementBidAdjustments")
        public var placementBidAdjustments: [Amazon.Ads.Sponsored.Products.Global.CreatePlacementBidAdjustment]?

        public init(placementBidAdjustments: [Amazon.Ads.Sponsored.Products.Global.CreatePlacementBidAdjustment]? = nil) {
            self.placementBidAdjustments = placementBidAdjustments
        }
    }
}
