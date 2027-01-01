public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var targets: Amazon.Ads.Sponsored.Brands.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Targets {
    public func create(
        targets: [Amazon.Ads.Sponsored.Brands.TargetCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.create(
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Create(targets: targets)
        )
    }

    public func delete(targetIds: [String], account: String? = nil, profile: String? = nil) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.delete(
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Delete(targetIds: targetIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Brands.TargetAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Brands.TargetAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Brands.TargetCampaignIdFilter? = nil,
        keywordFilter: Amazon.Ads.Sponsored.Brands.TargetKeywordFilter? = nil,
        matchTypeFilter: Amazon.Ads.Sponsored.Brands.TargetMatchTypeFilter? = nil,
        maxResults: Int32? = nil,
        nativeLanguageLocaleFilter: Amazon.Ads.Sponsored.Brands.TargetLanguageLocaleFilter? = nil,
        negativeFilter: Amazon.Ads.Sponsored.Brands.TargetNegativeFilter? = nil,
        nextToken: String? = nil,
        stateFilter: Amazon.Ads.Sponsored.Brands.TargetStateFilter? = nil,
        targetIdFilter: Amazon.Ads.Sponsored.Brands.TargetTargetIdFilter? = nil,
        targetTypeFilter: Amazon.Ads.Sponsored.Brands.TargetTargetTypeFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetSuccessResponse {
        try await self.contract.targets.query(
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                campaignIdFilter: campaignIdFilter,
                keywordFilter: keywordFilter,
                matchTypeFilter: matchTypeFilter,
                maxResults: maxResults,
                nativeLanguageLocaleFilter: nativeLanguageLocaleFilter,
                negativeFilter: negativeFilter,
                nextToken: nextToken,
                stateFilter: stateFilter,
                targetIdFilter: targetIdFilter,
                targetTypeFilter: targetTypeFilter
            )
        )
    }

    public func update(
        targets: [Amazon.Ads.Sponsored.Brands.TargetUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.TargetMultiStatusResponse {
        try await self.contract.targets.update(
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Targets.Request.Update(targets: targets)
        )
    }
}
