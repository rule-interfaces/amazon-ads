public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLocation: Hashable, Sendable, JSON.Coded {
        @Named("geoLocationId")
        public var geoLocationId: String
        public var location: Amazon.Ads.DSP.GeoLocationUnion

        public init(geoLocationId: String, location: Amazon.Ads.DSP.GeoLocationUnion) {
            self.geoLocationId = geoLocationId
            self.location = location
        }
    }
}
