public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var ads: Amazon.Ads.DSP.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Ads {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.Ads.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse {
        try await self.contract.ads.create(headers, request)
    }

    public func query(
        _ headers: AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders,
        _ request: AmazonAdsDSPContracts.API.Ads.Request.Query
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdSuccessResponse {
        try await self.contract.ads.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders,
        _ request: AmazonAdsDSPContracts.API.Ads.Request.Update
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse {
        try await self.contract.ads.update(headers, request)
    }
}
