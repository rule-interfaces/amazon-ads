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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdSuccessResponse {
        try await self.contract.ads.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Ads.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdMultiStatusResponse {
        try await self.contract.ads.update(headers, request)
    }
}
