public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationIndexSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("locationIndexes")
        public var locationIndexes: [Amazon.Ads.DSP.LocationIndex]?
        @Named("nextToken")
        public var nextToken: String?

        public init(locationIndexes: [Amazon.Ads.DSP.LocationIndex]? = nil, nextToken: String? = nil) {
            self.locationIndexes = locationIndexes
            self.nextToken = nextToken
        }
    }
}
