public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct AdExtensions: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var adExtensions: Amazon.Ads.Sponsored.Brands.Path.AdExtensions { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.AdExtensions {
    public func create(
        adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.create(
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Create(adExtensions: adExtensions)
        )
    }

    public func query(
        adExtensionIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionIdFilter? = nil,
        adExtensionStatusFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionStatusFilter? = nil,
        adExtensionTypeFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdExtensionTypeFilter? = nil,
        adGroupIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdIdFilter? = nil,
        adProductFilter: Amazon.Ads.Sponsored.Brands.AdExtensionAdProductFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Brands.AdExtensionStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Query(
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
        adExtensions: [Amazon.Ads.Sponsored.Brands.AdExtensionUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.update(
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Update(adExtensions: adExtensions)
        )
    }
}
