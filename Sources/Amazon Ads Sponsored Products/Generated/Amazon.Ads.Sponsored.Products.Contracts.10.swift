public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var ads: Amazon.Ads.Sponsored.Products.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Ads {
    public func create(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdSuccessResponse {
        try await self.contract.ads.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Ads.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Ads.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdMultiStatusResponse {
        try await self.contract.ads.update(headers, request)
    }
}
