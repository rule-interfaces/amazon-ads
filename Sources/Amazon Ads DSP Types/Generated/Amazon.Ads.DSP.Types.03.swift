public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupSuccessResponse: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [Amazon.Ads.DSP.AdGroup]?
        @Named("nextToken")
        public var nextToken: String?

        public init(adGroups: [Amazon.Ads.DSP.AdGroup]? = nil, nextToken: String? = nil) {
            self.adGroups = adGroups
            self.nextToken = nextToken
        }
    }
}
