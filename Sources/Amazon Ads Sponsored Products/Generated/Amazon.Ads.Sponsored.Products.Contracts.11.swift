public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var campaigns: Amazon.Ads.Sponsored.Products.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Campaigns {
    public func create(
        campaigns: [Amazon.Ads.Sponsored.Products.CampaignCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Create(campaigns: campaigns)
        )
    }

    public func delete(
        campaignIds: [String],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.delete(
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Delete(campaignIds: campaignIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.CampaignAdProductFilter,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.CampaignCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Products.CampaignNameFilter? = nil,
        nextToken: String? = nil,
        portfolioIdFilter: Amazon.Ads.Sponsored.Products.CampaignPortfolioIdFilter? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.CampaignStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignSuccessResponse {
        try await self.contract.campaigns.query(
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Query(
                adProductFilter: adProductFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                portfolioIdFilter: portfolioIdFilter,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        campaigns: [Amazon.Ads.Sponsored.Products.CampaignUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Update(campaigns: campaigns)
        )
    }
}
