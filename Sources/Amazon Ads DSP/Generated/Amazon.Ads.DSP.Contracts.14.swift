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
    public func create(adAssociations: [Amazon.Ads.DSP.AdAssociationCreate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.create(
            AmazonAdsDSPContracts.API.AdAssociations.Request.CreateHeaders(account: account),
            AmazonAdsDSPContracts.API.AdAssociations.Request.Create(adAssociations: adAssociations)
        )
    }

    public func delete(adAssociationIds: [String], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.delete(
            AmazonAdsDSPContracts.API.AdAssociations.Request.DeleteHeaders(account: account),
            AmazonAdsDSPContracts.API.AdAssociations.Request.Delete(adAssociationIds: adAssociationIds)
        )
    }

    public func query(
        account: String,
        adAssociationIdFilter: Amazon.Ads.DSP.AdAssociationAdAssociationIdFilter? = nil,
        adGroupIdFilter: Amazon.Ads.DSP.AdAssociationAdGroupIdFilter? = nil,
        adIdFilter: Amazon.Ads.DSP.AdAssociationAdIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationSuccessResponse {
        try await self.contract.adAssociations.query(
            AmazonAdsDSPContracts.API.AdAssociations.Request.QueryHeaders(account: account),
            AmazonAdsDSPContracts.API.AdAssociations.Request.Query(
                adAssociationIdFilter: adAssociationIdFilter,
                adGroupIdFilter: adGroupIdFilter,
                adIdFilter: adIdFilter,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func update(adAssociations: [Amazon.Ads.DSP.AdAssociationUpdate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdAssociationMultiStatusResponse {
        try await self.contract.adAssociations.update(
            AmazonAdsDSPContracts.API.AdAssociations.Request.UpdateHeaders(account: account),
            AmazonAdsDSPContracts.API.AdAssociations.Request.Update(adAssociations: adAssociations)
        )
    }
}
