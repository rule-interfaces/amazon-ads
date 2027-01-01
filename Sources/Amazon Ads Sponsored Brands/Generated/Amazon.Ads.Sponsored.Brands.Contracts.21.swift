public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var campaigns: Amazon.Ads.Sponsored.Brands.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Campaigns {
    public func create(
        campaigns: [Amazon.Ads.Sponsored.Brands.CampaignCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Create(campaigns: campaigns)
        )
    }

    public func delete(
        campaignIds: [String],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.delete(
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Delete(campaignIds: campaignIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Brands.CampaignAdProductFilter,
        campaignIdFilter: Amazon.Ads.Sponsored.Brands.CampaignCampaignIdFilter? = nil,
        goalFilter: Amazon.Ads.Sponsored.Brands.CampaignGoalFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Brands.CampaignNameFilter? = nil,
        nextToken: String? = nil,
        portfolioIdFilter: Amazon.Ads.Sponsored.Brands.CampaignPortfolioIdFilter? = nil,
        stateFilter: Amazon.Ads.Sponsored.Brands.CampaignStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignSuccessResponse {
        try await self.contract.campaigns.query(
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Query(
                adProductFilter: adProductFilter,
                campaignIdFilter: campaignIdFilter,
                goalFilter: goalFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                portfolioIdFilter: portfolioIdFilter,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        campaigns: [Amazon.Ads.Sponsored.Brands.CampaignUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Update(campaigns: campaigns)
        )
    }
}
