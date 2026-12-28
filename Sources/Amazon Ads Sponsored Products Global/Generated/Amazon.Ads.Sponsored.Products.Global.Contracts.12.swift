public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var targets: Amazon.Ads.Sponsored.Products.Global.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Targets {
    public func create(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetSuccessResponse {
        try await self.contract.targets.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.update(headers, request)
    }
}
