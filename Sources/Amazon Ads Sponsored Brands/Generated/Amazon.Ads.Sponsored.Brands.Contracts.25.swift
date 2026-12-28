public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var targets: Amazon.Ads.Sponsored.Brands.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Targets {
    public func create(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetSuccessResponse {
        try await self.contract.targets.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.update(headers, request)
    }
}
