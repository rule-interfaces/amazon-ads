public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.DSP.Campaign]?
        @Named("nextToken")
        public var nextToken: String?

        public init(campaigns: [Amazon.Ads.DSP.Campaign]? = nil, nextToken: String? = nil) {
            self.campaigns = campaigns
            self.nextToken = nextToken
        }
    }
}
