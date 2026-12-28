public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var campaigns: Amazon.Ads.Sponsored.Products.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Campaigns {
    public func create(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignSuccessResponse {
        try await self.contract.campaigns.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredProductsContracts.API.Campaigns.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(headers, request)
    }
}
