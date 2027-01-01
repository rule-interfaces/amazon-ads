public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var campaigns: Amazon.Ads.Sponsored.Products.Global.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Campaigns {
    public func create(
        campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignCreate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.create(
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create(campaigns: campaigns)
        )
    }

    public func delete(
        campaignIds: [String],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.delete(
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Delete(campaignIds: campaignIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.Global.CampaignAdProductFilter,
        account: String,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignCampaignIdFilter? = nil,
        marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.CampaignMarketplaceScopeFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Products.Global.CampaignNameFilter? = nil,
        nextToken: String? = nil,
        portfolioIdFilter: Amazon.Ads.Sponsored.Products.Global.CampaignPortfolioIdFilter? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.Global.CampaignStateFilter? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignSuccessResponse {
        try await self.contract.campaigns.query(
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Query(
                adProductFilter: adProductFilter,
                campaignIdFilter: campaignIdFilter,
                marketplaceScopeFilter: marketplaceScopeFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                portfolioIdFilter: portfolioIdFilter,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        campaigns: [Amazon.Ads.Sponsored.Products.Global.CampaignUpdate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.update(
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Update(campaigns: campaigns)
        )
    }
}
