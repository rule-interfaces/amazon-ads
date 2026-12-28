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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse {
        try await self.contract.advertisingDealTargets.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetMultiStatusResponse {
        try await self.contract.advertisingDealTargets.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealTargetSuccessResponse {
        try await self.contract.advertisingDealTargets.query(headers, request)
    }
}
