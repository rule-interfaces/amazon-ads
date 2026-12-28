public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2

extension Amazon.Ads.DSP.Path {
    public struct Commitments: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var commitments: Amazon.Ads.DSP.Path.Commitments { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.Commitments {
    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func list(nextToken: String? = nil, maxResults: Int32? = nil) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSuccessResponse {
        try await self.contract.commitments.list(AmazonAdsDSPContracts.API.Commitments.Request.ListQuery(nextToken: nextToken, maxResults: maxResults))
    }

    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func create(commitments: [Amazon.Ads.DSP.CommitmentCreate]) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse {
        try await self.contract.commitments.create(AmazonAdsDSPContracts.API.Commitments.Request.Create(commitments: commitments))
    }

    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func query(
        advertiserIdsFilter: Amazon.Ads.DSP.CommitmentAdvertiserAccountIdFilter? = nil,
        campaignIdsFilter: Amazon.Ads.DSP.CommitmentCampaignIdFilter? = nil,
        commitmentIdFilter: Amazon.Ads.DSP.CommitmentCommitmentIdFilter? = nil,
        commitmentNameFilter: Amazon.Ads.DSP.CommitmentCommitmentNameFilter? = nil,
        dealIdsFilter: Amazon.Ads.DSP.CommitmentAdvertisingDealIdFilter? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        spendCalculationModeFilter: Amazon.Ads.DSP.CommitmentSpendCalculationModeFilter? = nil
    ) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSuccessResponse {
        try await self.contract.commitments.query(
            AmazonAdsDSPContracts.API.Commitments.Request.Query(
                advertiserIdsFilter: advertiserIdsFilter,
                campaignIdsFilter: campaignIdsFilter,
                commitmentIdFilter: commitmentIdFilter,
                commitmentNameFilter: commitmentNameFilter,
                dealIdsFilter: dealIdsFilter,
                maxResults: maxResults,
                nextToken: nextToken,
                spendCalculationModeFilter: spendCalculationModeFilter
            )
        )
    }

    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func retrieve(commitmentIds: [String]) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse {
        try await self.contract.commitments.retrieve(AmazonAdsDSPContracts.API.Commitments.Request.Retrieve(commitmentIds: commitmentIds))
    }

    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func update(commitments: [Amazon.Ads.DSP.CommitmentUpdate]) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentMultiStatusResponse {
        try await self.contract.commitments.update(AmazonAdsDSPContracts.API.Commitments.Request.Update(commitments: commitments))
    }
}
