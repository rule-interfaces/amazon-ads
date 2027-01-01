public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1

extension Amazon.Ads.DSP.Path {
    public struct Campaigns: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var campaigns: Amazon.Ads.DSP.Path.Campaigns { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Campaigns {
    public func create(campaigns: [Amazon.Ads.DSP.CampaignCreate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse {
        try await self.contract.campaigns.create(AmazonAdsDSPContracts.API.Campaigns.Request.CreateHeaders(account: account), AmazonAdsDSPContracts.API.Campaigns.Request.Create(campaigns: campaigns))
    }

    public func query(
        adProductFilter: Amazon.Ads.DSP.CampaignAdProductFilter,
        account: String,
        campaignIdFilter: Amazon.Ads.DSP.CampaignCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.DSP.CampaignStateFilter? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignSuccessResponse {
        try await self.contract.campaigns.query(
            AmazonAdsDSPContracts.API.Campaigns.Request.QueryHeaders(account: account),
            AmazonAdsDSPContracts.API.Campaigns.Request.Query(
                adProductFilter: adProductFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(campaigns: [Amazon.Ads.DSP.CampaignUpdate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CampaignMultiStatusResponse {
        try await self.contract.campaigns.update(AmazonAdsDSPContracts.API.Campaigns.Request.UpdateHeaders(account: account), AmazonAdsDSPContracts.API.Campaigns.Request.Update(campaigns: campaigns))
    }
}
