public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2

extension Amazon.Ads.DSP.Path {
    public struct AdAssociations: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var adAssociations: Amazon.Ads.DSP.Path.AdAssociations { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.AdAssociations {
    public func create(
        _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders,
        _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Create
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.create(headers, request)
    }

    public func delete(
        _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders,
        _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Delete
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.delete(headers, request)
    }

    public func query(
        _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders,
        _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Query
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationSuccessResponse {
        try await self.contract.adAssociations.query(headers, request)
    }

    public func update(
        _ headers: AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders,
        _ request: AmazonAdsDSPContracts.API.AdAssociations.Request.Update
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.update(headers, request)
    }
}
