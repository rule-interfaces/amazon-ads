public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var ads: Amazon.Ads.Sponsored.Products.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Ads {
    public func create(
        ads: [Amazon.Ads.Sponsored.Products.AdCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.create(
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.Create(ads: ads)
        )
    }

    public func delete(adIds: [String], account: String? = nil, profile: String? = nil) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.delete(
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.Delete(adIds: adIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.AdAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Products.AdAdIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.AdCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.AdStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdSuccessResponse {
        try await self.contract.ads.query(
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                adIdFilter: adIdFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        ads: [Amazon.Ads.Sponsored.Products.AdUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.update(
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Ads.Request.Update(ads: ads)
        )
    }
}
