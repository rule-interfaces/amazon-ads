public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1

extension Amazon.Ads.DSP.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var adGroups: Amazon.Ads.DSP.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.AdGroups {
    public func create(adGroups: [Amazon.Ads.DSP.AdGroupCreate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders(account: account), AmazonAdsDSPContracts.API.AdGroups.Request.Create(adGroups: adGroups))
    }

    public func query(
        adProductFilter: Amazon.Ads.DSP.AdGroupAdProductFilter,
        account: String,
        adGroupIdFilter: Amazon.Ads.DSP.AdGroupAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.DSP.AdGroupCampaignIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.DSP.AdGroupStateFilter? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(
            AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders(account: account),
            AmazonAdsDSPContracts.API.AdGroups.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                campaignIdFilter: campaignIdFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter
            )
        )
    }

    public func update(adGroups: [Amazon.Ads.DSP.AdGroupUpdate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders(account: account), AmazonAdsDSPContracts.API.AdGroups.Request.Update(adGroups: adGroups))
    }
}
