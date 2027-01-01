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
        locationIndexes: [Amazon.Ads.DSP.LocationIndexCreate],
        account: String? = nil,
        manager: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.create(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.CreateHeaders(account: account, manager: manager),
            AmazonAdsDSPContracts.API.LocationIndexes.Request.Create(locationIndexes: locationIndexes)
        )
    }

    public func list(
        nextToken: String? = nil,
        maxResults: Int32? = nil,
        account: String? = nil,
        manager: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexSuccessResponse {
        try await self.contract.locationIndexes.list(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.ListQuery(nextToken: nextToken, maxResults: maxResults),
            AmazonAdsDSPContracts.API.LocationIndexes.Request.ListHeaders(account: account, manager: manager)
        )
    }

    public func retrieve(indexIds: [String], account: String? = nil, manager: String? = nil) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.retrieve(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.RetrieveHeaders(account: account, manager: manager),
            AmazonAdsDSPContracts.API.LocationIndexes.Request.Retrieve(indexIds: indexIds)
        )
    }

    public func update(
        locationIndexes: [Amazon.Ads.DSP.LocationIndexUpdate],
        account: String? = nil,
        manager: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.LocationIndexMultiStatusResponse {
        try await self.contract.locationIndexes.update(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.UpdateHeaders(account: account, manager: manager),
            AmazonAdsDSPContracts.API.LocationIndexes.Request.Update(locationIndexes: locationIndexes)
        )
    }
}
