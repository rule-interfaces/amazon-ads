public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct LocationIndexes: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var locationIndexes: Amazon.Ads.DSP.Path.LocationIndexes { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.LocationIndexes {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.create(headers, request)
    }

    public func list(
        _ query: AmazonAdsDSPContracts.API.LocationIndexes.Request.ListQuery,
        _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexSuccessResponse {
        try await self.contract.locationIndexes.list(query, headers)
    }

    public func retrieve(
        _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders,
        _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Retrieve
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.retrieve(headers, request)
    }

    public func update(
        _ headers: AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders,
        _ request: AmazonAdsDSPContracts.API.LocationIndexes.Request.Update
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.update(headers, request)
    }
}
