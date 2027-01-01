public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct AdExtensions: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var adExtensions: Amazon.Ads.Sponsored.Products.Global.Path.AdExtensions { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.AdExtensions {
    public func create(
        adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionCreate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors {
        try await self.contract.adExtensions.create(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Create(adExtensions: adExtensions)
        )
    }

    public func query(
        account: String,
        adExtensionIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionIdFilter? = nil,
        adExtensionStatusFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionStatusFilter? = nil,
        adExtensionTypeFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdExtensionTypeFilter? = nil,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdIdFilter? = nil,
        adProductFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionAdProductFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.Global.AdExtensionStateFilter? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Query(
                adExtensionIdFilter: adExtensionIdFilter,
                adExtensionStatusFilter: adExtensionStatusFilter,
                adExtensionTypeFilter: adExtensionTypeFilter,
                adGroupIdFilter: adGroupIdFilter,
                adIdFilter: adIdFilter,
                adProductFilter: adProductFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        adExtensions: [Amazon.Ads.Sponsored.Products.Global.AdExtensionUpdate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors {
        try await self.contract.adExtensions.update(
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Update(adExtensions: adExtensions)
        )
    }
}
