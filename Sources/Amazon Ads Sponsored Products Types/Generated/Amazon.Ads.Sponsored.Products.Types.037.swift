import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var campaigns: [Amazon.Ads.Sponsored.Products.Campaign]?
        @Named("nextToken")
        public var nextToken: String?

        public init(campaigns: [Amazon.Ads.Sponsored.Products.Campaign]? = nil, nextToken: String? = nil) {
            self.campaigns = campaigns
            self.nextToken = nextToken
        }
    }
}
