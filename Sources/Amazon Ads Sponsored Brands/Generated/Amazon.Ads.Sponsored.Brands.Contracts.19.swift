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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealSuccessResponse {
        try await self.contract.advertisingDeals.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdvertisingDealMultiStatusResponse {
        try await self.contract.advertisingDeals.update(headers, request)
    }
}
