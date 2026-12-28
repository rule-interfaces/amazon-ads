public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var campaigns: Amazon.Ads.Sponsored.Brands.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Campaigns {
    public func create(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.DeleteHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Delete
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignSuccessResponse {
        try await self.contract.campaigns.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.UpdateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Campaigns.Request.Update
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(headers, request)
    }
}
