public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct CampaignForecasts: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var campaignForecasts: Amazon.Ads.DSP.Path.CampaignForecasts { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.CampaignForecasts {
    public func retrieve(
        _ headers: AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders,
        _ request: AmazonAdsDSPContracts.API.CampaignForecasts.Request.Retrieve
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignForecastMultiStatusResponse {
        try await self.contract.campaignForecasts.retrieve(headers, request)
    }
}
