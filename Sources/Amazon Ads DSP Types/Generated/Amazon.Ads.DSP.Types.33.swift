public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLocationMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named("geoLocation")
        public var geoLocation: Amazon.Ads.DSP.GeoLocation
        public var index: Int32

        public init(geoLocation: Amazon.Ads.DSP.GeoLocation, index: Int32) {
            self.geoLocation = geoLocation
            self.index = index
        }
    }
}
