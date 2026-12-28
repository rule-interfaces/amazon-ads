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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.update(headers, request)
    }
}
