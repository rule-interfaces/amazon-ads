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
        _ headers: AmazonAdsDSPContracts.API.GeoLocations.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.GeoLocations.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.GeoLocationMultiStatusResponse {
        try await self.contract.geoLocations.create(headers, request)
    }
}
