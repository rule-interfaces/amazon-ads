public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var adGroups: Amazon.Ads.Sponsored.Products.Global.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.AdGroups {
    public func create(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.AdGroupMultiStatusResponseWithPartialErrors {
        try await self.contract.adGroups.update(headers, request)
    }
}
