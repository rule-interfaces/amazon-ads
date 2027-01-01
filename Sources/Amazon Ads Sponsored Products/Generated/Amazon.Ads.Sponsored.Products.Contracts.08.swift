public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct AdExtensions: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var adExtensions: Amazon.Ads.Sponsored.Products.Path.AdExtensions { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.AdExtensions {
    public func create(
        adExtensions: [Amazon.Ads.Sponsored.Products.AdExtensionCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.create(
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Create(adExtensions: adExtensions)
        )
    }

    public func query(
        adExtensionIdFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionIdFilter? = nil,
        adExtensionStatusFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionStatusFilter? = nil,
        adExtensionTypeFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdExtensionTypeFilter? = nil,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdIdFilter? = nil,
        adProductFilter: Amazon.Ads.Sponsored.Products.AdExtensionAdProductFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.AdExtensionStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Query(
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
        adExtensions: [Amazon.Ads.Sponsored.Products.AdExtensionUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.update(
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Update(adExtensions: adExtensions)
        )
    }
}
