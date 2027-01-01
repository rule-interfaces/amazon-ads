public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Path {
    public var targets: Amazon.Ads.Sponsored.Products.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Path.Targets {
    public func create(
        targets: [Amazon.Ads.Sponsored.Products.TargetCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.create(
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.Create(targets: targets)
        )
    }

    public func delete(
        targetIds: [String],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.delete(
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.DeleteHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.Delete(targetIds: targetIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.TargetAdProductFilter,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.TargetAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.TargetCampaignIdFilter? = nil,
        keywordFilter: Amazon.Ads.Sponsored.Products.TargetKeywordFilter? = nil,
        matchTypeFilter: Amazon.Ads.Sponsored.Products.TargetMatchTypeFilter? = nil,
        maxResults: Int32? = nil,
        negativeFilter: Amazon.Ads.Sponsored.Products.TargetNegativeFilter? = nil,
        nextToken: String? = nil,
        productIdFilter: Amazon.Ads.Sponsored.Products.TargetProductIdFilter? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.TargetStateFilter? = nil,
        targetIdFilter: Amazon.Ads.Sponsored.Products.TargetTargetIdFilter? = nil,
        targetTypeFilter: Amazon.Ads.Sponsored.Products.TargetTargetTypeFilter? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetSuccessResponse {
        try await self.contract.targets.query(
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.QueryHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                campaignIdFilter: campaignIdFilter,
                keywordFilter: keywordFilter,
                matchTypeFilter: matchTypeFilter,
                maxResults: maxResults,
                negativeFilter: negativeFilter,
                nextToken: nextToken,
                productIdFilter: productIdFilter,
                stateFilter: stateFilter,
                targetIdFilter: targetIdFilter,
                targetTypeFilter: targetTypeFilter
            )
        )
    }

    public func update(
        targets: [Amazon.Ads.Sponsored.Products.TargetUpdate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Failure) -> Amazon.Ads.Sponsored.Products.TargetMultiStatusResponse {
        try await self.contract.targets.update(
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.UpdateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredProductsContracts.API.Targets.Request.Update(targets: targets)
        )
    }
}
