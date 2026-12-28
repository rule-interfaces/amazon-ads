public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var campaigns: Amazon.Ads.Sponsored.Products.Global.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Campaigns {
    public func create(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignSuccessResponse {
        try await self.contract.campaigns.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusResponseWithPartialErrors {
        try await self.contract.campaigns.update(headers, request)
    }
}
