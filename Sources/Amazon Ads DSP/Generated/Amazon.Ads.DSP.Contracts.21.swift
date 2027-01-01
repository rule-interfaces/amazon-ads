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
        campaignForecastDescriptions: [Amazon.Ads.DSP.CampaignForecastDescription],
        account: String
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignForecastMultiStatusResponse {
        try await self.contract.campaignForecasts.retrieve(
            AmazonAdsDSPContracts.API.CampaignForecasts.Request.RetrieveHeaders(account: account),
            AmazonAdsDSPContracts.API.CampaignForecasts.Request.Retrieve(campaignForecastDescriptions: campaignForecastDescriptions)
        )
    }
}
