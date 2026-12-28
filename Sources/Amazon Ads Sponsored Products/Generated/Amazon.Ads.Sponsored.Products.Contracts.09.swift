public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var adGroups: Amazon.Ads.Sponsored.Products.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.AdGroups {
    public func create(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.AdGroups.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(headers, request)
    }
}
