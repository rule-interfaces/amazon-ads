import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Brands.Campaign]?
        @Named("nextToken")
        public var nextToken: String?

        public init(campaigns: [Amazon.Ads.Sponsored.Brands.Campaign]? = nil, nextToken: String? = nil) {
            self.campaigns = campaigns
            self.nextToken = nextToken
        }
    }
}
