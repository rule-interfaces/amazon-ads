public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var adGroups: Amazon.Ads.Sponsored.Products.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.AdGroups {
    public func create(
        adGroups: [Amazon.Ads.Sponsored.Products.AdGroupCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Create(adGroups: adGroups)
        )
    }

    public func delete(
        adGroupIds: [String],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.delete(
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Delete(adGroupIds: adGroupIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.AdGroupAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdGroupAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.AdGroupCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Products.AdGroupNameFilter? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.AdGroupStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Query(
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
        adGroups: [Amazon.Ads.Sponsored.Products.AdGroupUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Update(adGroups: adGroups)
        )
    }
}
