public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var ads: Amazon.Ads.Sponsored.Products.Global.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Ads {
    public func create(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdSuccessResponse {
        try await self.contract.ads.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdMultiStatusResponseWithPartialErrors {
        try await self.contract.ads.update(headers, request)
    }
}
