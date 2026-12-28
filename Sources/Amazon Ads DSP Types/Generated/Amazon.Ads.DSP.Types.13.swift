public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLocationCreate: Hashable, Sendable, JSON.Coded {
        public var location: Amazon.Ads.DSP.CreateGeoLocationUnion

        public init(location: Amazon.Ads.DSP.CreateGeoLocationUnion) {
            self.location = location
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLocationMultiStatusResponse: Hashable, Sendable, JSON.Coded {
        public var error: [Amazon.Ads.DSP.IndexedErrors]?
        public var success: [Amazon.Ads.DSP.GeoLocationMultiStatusSuccess]?

        public init(error: [Amazon.Ads.DSP.IndexedErrors]? = nil, success: [Amazon.Ads.DSP.GeoLocationMultiStatusSuccess]? = nil) {
            self.error = error
            self.success = success
        }
    }
}
