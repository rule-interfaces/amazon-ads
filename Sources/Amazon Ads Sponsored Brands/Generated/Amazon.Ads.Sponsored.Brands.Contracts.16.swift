public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var adGroups: Amazon.Ads.Sponsored.Brands.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.AdGroups {
    public func create(
        adGroups: [Amazon.Ads.Sponsored.Brands.AdGroupCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Create(adGroups: adGroups)
        )
    }

    public func delete(
        adGroupIds: [String],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.delete(
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Delete(adGroupIds: adGroupIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Brands.AdGroupAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Brands.AdGroupAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Brands.AdGroupCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Brands.AdGroupNameFilter? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Brands.AdGroupStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        adGroups: [Amazon.Ads.Sponsored.Brands.AdGroupUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Update(adGroups: adGroups)
        )
    }
}
