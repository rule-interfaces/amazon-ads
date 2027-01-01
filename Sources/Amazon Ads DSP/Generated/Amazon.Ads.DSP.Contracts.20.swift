public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2

extension Amazon.Ads.DSP.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var targets: Amazon.Ads.DSP.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Targets {
    public func create(targets: [Amazon.Ads.DSP.TargetCreate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse {
        try await self.contract.targets.create(AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders(account: account), AmazonAdsDSPContracts.API.Targets.Request.Create(targets: targets))
    }

    public func delete(targetIds: [String], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse {
        try await self.contract.targets.delete(AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders(account: account), AmazonAdsDSPContracts.API.Targets.Request.Delete(targetIds: targetIds))
    }

    public func query(
        adProductFilter: Amazon.Ads.DSP.TargetAdProductFilter,
        account: String,
        adGroupIdFilter: Amazon.Ads.DSP.TargetAdGroupIdFilter? = nil,
        inventorySourceIdFilter: Amazon.Ads.DSP.TargetMarketplaceStringValueFilter? = nil,
        inventorySourceTypeFilter: Amazon.Ads.DSP.TargetInventorySourceTypeFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.DSP.TargetStateFilter? = nil,
        targetTypeFilter: Amazon.Ads.DSP.TargetTargetTypeFilter? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetSuccessResponse {
        try await self.contract.targets.query(
            AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders(account: account),
            AmazonAdsDSPContracts.API.Targets.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                inventorySourceIdFilter: inventorySourceIdFilter,
                inventorySourceTypeFilter: inventorySourceTypeFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                stateFilter: stateFilter,
                targetTypeFilter: targetTypeFilter
            )
        )
    }
}
