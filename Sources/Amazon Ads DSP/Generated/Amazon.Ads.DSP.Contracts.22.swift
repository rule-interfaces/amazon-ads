public import Amazon_Ads_DSP_Types
public import Amazon_Ads_DSP_Types_1

extension Amazon.Ads.DSP.Path {
    public struct CommitmentSpends: Sendable {
        package let contract: AmazonAdsDSPContracts.API
    }
}

extension Amazon.Ads.DSP.Path {
    public var commitmentSpends: Amazon.Ads.DSP.Path.CommitmentSpends { .init(contract: contract) }
}

extension Amazon.Ads.DSP.Path.CommitmentSpends {
    @available(*, deprecated, message: "Amazon turns this call off in August 2027 and lets no new client use it since October 2026.")
    public func retrieve(commitmentIds: [Amazon.Ads.DSP.CommitmentSpendIdentifier]) async throws(Amazon.Ads.DSP.Failure) -> Amazon.Ads.DSP.CommitmentSpendMultiStatusResponse {
        try await self.contract.commitmentSpends.retrieve(AmazonAdsDSPContracts.API.CommitmentSpends.Request.Retrieve(commitmentIds: commitmentIds))
    }
}
