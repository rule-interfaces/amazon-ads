public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct AdvertisingDeals: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var advertisingDeals: Amazon.Ads.Sponsored.Brands.Path.AdvertisingDeals { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.AdvertisingDeals {
    public func create(
        advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealCreate]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.create(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Create(advertisingDeals: advertisingDeals)
        )
    }

    public func delete(
        advertisingDealIds: [String]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.delete(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Delete(advertisingDealIds: advertisingDealIds)
        )
    }

    public func query(
        advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealAdvertisingDealIdFilter? = nil,
        maxResults: Int32? = nil,
        nameFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealNameFilter? = nil,
        nextToken: String? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealSuccessResponse {
        try await self.contract.advertisingDeals.query(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Query(advertisingDealIdFilter: advertisingDealIdFilter, maxResults: maxResults, nameFilter: nameFilter, nextToken: nextToken)
        )
    }

    public func update(
        advertisingDeals: [Amazon.Ads.Sponsored.Brands.AdvertisingDealUpdate]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.update(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Update(advertisingDeals: advertisingDeals)
        )
    }
}
