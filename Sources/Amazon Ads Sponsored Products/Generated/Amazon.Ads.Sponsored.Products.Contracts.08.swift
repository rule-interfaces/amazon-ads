public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct AdExtensions: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var adExtensions: Amazon.Ads.Sponsored.Products.Path.AdExtensions { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.AdExtensions {
    public func create(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdExtensions.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdExtensionMultiStatusResponse {
        try await self.contract.adExtensions.update(headers, request)
    }
}
