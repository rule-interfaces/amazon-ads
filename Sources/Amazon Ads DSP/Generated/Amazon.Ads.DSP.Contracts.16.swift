public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1

extension Amazon.Ads.DSP.Path {
    public struct Ads: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var ads: Amazon.Ads.DSP.Path.Ads { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Ads {
    public func create(ads: [Amazon.Ads.DSP.AdCreate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse {
        try await self.contract.ads.create(AmazonAdsDSPContracts.API.Ads.Request.CreateHeaders(account: account), AmazonAdsDSPContracts.API.Ads.Request.Create(ads: ads))
    }

    public func query(
        adProductFilter: Amazon.Ads.DSP.AdAdProductFilter,
        account: String,
        adIdFilter: Amazon.Ads.DSP.AdAdIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdSuccessResponse {
        try await self.contract.ads.query(
            AmazonAdsDSPContracts.API.Ads.Request.QueryHeaders(account: account),
            AmazonAdsDSPContracts.API.Ads.Request.Query(adProductFilter: adProductFilter, adIdFilter: adIdFilter, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func update(ads: [Amazon.Ads.DSP.AdUpdate], account: String) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.AdMultiStatusResponse {
        try await self.contract.ads.update(AmazonAdsDSPContracts.API.Ads.Request.UpdateHeaders(account: account), AmazonAdsDSPContracts.API.Ads.Request.Update(ads: ads))
    }
}
