public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationIndexMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        @Named("locationIndex")
        public var locationIndex: Amazon.Ads.DSP.LocationIndex

        public init(index: Int32, locationIndex: Amazon.Ads.DSP.LocationIndex) {
            self.index = index
            self.locationIndex = locationIndex
        }
    }
}
