public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var adGroups: Amazon.Ads.Sponsored.Products.Global.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.AdGroups {
    public func create(
        adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupCreate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.create(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Create(adGroups: adGroups)
        )
    }

    public func delete(
        adGroupIds: [String],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.delete(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Delete(adGroupIds: adGroupIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupAdProductFilter,
        account: String,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupCampaignIdFilter? = nil,
        marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupMarketplaceScopeFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupNameFilter? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.Global.AdGroupStateFilter? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Query(
                adProductFilter: adProductFilter,
                campaignIdFilter: campaignIdFilter,
                marketplaceScopeFilter: marketplaceScopeFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        adGroups: [Amazon.Ads.Sponsored.Products.Global.AdGroupUpdate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.update(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Update(adGroups: adGroups)
        )
    }
}
