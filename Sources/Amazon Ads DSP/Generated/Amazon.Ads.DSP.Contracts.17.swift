public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var campaigns: Amazon.Ads.DSP.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Campaigns {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders,
        _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Query
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignSuccessResponse {
        try await self.contract.campaigns.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders,
        _ request: AmazonAdsDSPContracts.API.Campaigns.Request.Update
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(headers, request)
    }
}
