public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var ads: Amazon.Ads.Sponsored.Products.Global.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Ads {
    public func create(
        ads: [Amazon.Ads.Sponsored.Products.Global.AdCreate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.create(
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Create(ads: ads)
        )
    }

    public func delete(adIds: [String], account: String) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.delete(
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Delete(adIds: adIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdAdProductFilter,
        account: String,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdAdIdFilter? = nil,
        marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.AdMarketplaceScopeFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.Global.AdStateFilter? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdSuccessResponse {
        try await self.contract.ads.query(
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                adIdFilter: adIdFilter,
                marketplaceScopeFilter: marketplaceScopeFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        ads: [Amazon.Ads.Sponsored.Products.Global.AdUpdate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.update(
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Update(ads: ads)
        )
    }
}
