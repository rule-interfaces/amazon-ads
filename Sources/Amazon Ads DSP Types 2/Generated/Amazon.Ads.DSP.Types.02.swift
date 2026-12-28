public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdAssociationMultiStatusResponse: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.DSP.IndexedErrors]?
        public var success: [Amazon.Ads.DSP.AdAssociationMultiStatusSuccess]?

        public init(error: [Amazon.Ads.DSP.IndexedErrors]? = nil, success: [Amazon.Ads.DSP.AdAssociationMultiStatusSuccess]? = nil) {
            self.error = error
            self.success = success
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMarketplaceStringValueFilter: Hashable, Sendable, JSON.Coded {
        public var include: [Amazon.Ads.DSP.MarketplaceStringValue]

        public init(include: [Amazon.Ads.DSP.MarketplaceStringValue]) {
            self.include = include
        }
    }
}
