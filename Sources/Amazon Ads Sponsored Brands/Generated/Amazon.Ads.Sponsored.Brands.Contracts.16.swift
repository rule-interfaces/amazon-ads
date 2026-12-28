public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var adGroups: Amazon.Ads.Sponsored.Brands.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.AdGroups {
    public func create(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdGroups.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(headers, request)
    }
}
