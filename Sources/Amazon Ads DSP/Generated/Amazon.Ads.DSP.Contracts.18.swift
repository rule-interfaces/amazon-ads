public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP.Path {
    public struct GeoLocations: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var geoLocations: Amazon.Ads.DSP.Path.GeoLocations { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.GeoLocations {
    public func create(
        geoLocations: [Amazon.Ads.DSP.GeoLocationCreate],
        account: String? = nil,
        manager: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.GeoLocationMultiStatusResponse {
        try await self.contract.geoLocations.create(
            AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders(account: account, manager: manager),
            AmazonAdsDSPContracts.API.GeoLocations.Request.Create(geoLocations: geoLocations)
        )
    }
}
