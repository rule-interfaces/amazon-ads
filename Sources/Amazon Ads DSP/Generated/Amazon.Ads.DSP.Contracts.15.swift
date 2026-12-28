public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct AdGroups: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var adGroups: Amazon.Ads.DSP.Path.AdGroups { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.AdGroups {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.QueryHeaders,
        _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Query
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupSuccessResponse {
        try await self.contract.adGroups.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsDSPContracts.API.AdGroups.Request.UpdateHeaders,
        _ request: AmazonAdsDSPContracts.API.AdGroups.Request.Update
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdGroupMultiStatusResponse {
        try await self.contract.adGroups.update(headers, request)
    }
}
