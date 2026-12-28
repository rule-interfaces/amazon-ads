public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var ads: [Amazon.Ads.DSP.Ad]?
        @Named("nextToken")
        public var nextToken: String?

        public init(ads: [Amazon.Ads.DSP.Ad]? = nil, nextToken: String? = nil) {
            self.ads = ads
            self.nextToken = nextToken
        }
    }
}
