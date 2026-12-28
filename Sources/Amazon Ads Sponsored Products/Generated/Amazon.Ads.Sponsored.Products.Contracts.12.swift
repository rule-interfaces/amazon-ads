public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var targets: Amazon.Ads.Sponsored.Products.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Targets {
    public func create(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetSuccessResponse {
        try await self.contract.targets.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Targets.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.update(headers, request)
    }
}
