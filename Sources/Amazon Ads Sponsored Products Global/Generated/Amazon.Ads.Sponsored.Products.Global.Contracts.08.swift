public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct AdExtensions: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var adExtensions: Amazon.Ads.Sponsored.Products.Global.Path.AdExtensions { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.AdExtensions {
    public func create(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors {
        try await self.contract.adExtensions.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionSuccessResponse {
        try await self.contract.adExtensions.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdExtensionMultiStatusResponseWithPartialErrors {
        try await self.contract.adExtensions.update(headers, request)
    }
}
