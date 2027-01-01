public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct AdvertisingDealTargets: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var advertisingDealTargets: Amazon.Ads.Sponsored.Brands.Path.AdvertisingDealTargets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.AdvertisingDealTargets {
    public func create(
        advertisingDealTargets: [Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetCreate]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse {
        try await self.contract.advertisingDealTargets.create(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Create(advertisingDealTargets: advertisingDealTargets)
        )
    }

    public func delete(
        advertisingDealTargetIds: [String]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse {
        try await self.contract.advertisingDealTargets.delete(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Delete(advertisingDealTargetIds: advertisingDealTargetIds)
        )
    }

    public func query(
        advertisingDealIdFilter: Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetAdvertisingDealIdFilter,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetSuccessResponse {
        try await self.contract.advertisingDealTargets.query(
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Query(advertisingDealIdFilter: advertisingDealIdFilter, maxResults: maxResults, nextToken: nextToken)
        )
    }
}
