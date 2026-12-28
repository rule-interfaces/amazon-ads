public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var targets: Amazon.Ads.DSP.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Targets {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.Targets.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.Targets.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse {
        try await self.contract.targets.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsDSPContracts.API.Targets.Request.DeleteHeaders,
        _ request: AmazonAdsDSPContracts.API.Targets.Request.Delete
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetMultiStatusResponse {
        try await self.contract.targets.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsDSPContracts.API.Targets.Request.QueryHeaders,
        _ request: AmazonAdsDSPContracts.API.Targets.Request.Query
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.TargetSuccessResponse {
        try await self.contract.targets.query(headers, request)
    }
}
