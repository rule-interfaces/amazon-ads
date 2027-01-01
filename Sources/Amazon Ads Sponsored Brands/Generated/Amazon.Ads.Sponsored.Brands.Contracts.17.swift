public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var ads: Amazon.Ads.Sponsored.Brands.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Ads {
    public func create(
        ads: [Amazon.Ads.Sponsored.Brands.AdCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.create(
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Create(ads: ads)
        )
    }

    public func delete(adIds: [String], account: String? = nil, profile: String? = nil) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.delete(
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Delete(adIds: adIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Brands.AdAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Brands.AdAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.Sponsored.Brands.AdAdIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Brands.AdCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Brands.AdNameFilter? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Brands.AdStateFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdSuccessResponse {
        try await self.contract.ads.query(
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                adIdFilter: adIdFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nameFilter: nameFilter,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(
        ads: [Amazon.Ads.Sponsored.Brands.AdUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.update(
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Update(ads: ads)
        )
    }
}
