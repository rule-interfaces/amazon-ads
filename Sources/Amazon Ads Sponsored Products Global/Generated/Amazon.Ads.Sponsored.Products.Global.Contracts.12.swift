public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public struct Targets: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Path {
    public var targets: Amazon.Ads.Sponsored.Products.Global.Path.Targets { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Products.Global.Path.Targets {
    public func create(
        targets: [Amazon.Ads.Sponsored.Products.Global.TargetCreate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.create(
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.CreateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Create(targets: targets)
        )
    }

    public func delete(
        targetIds: [String],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.delete(
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.DeleteHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Delete(targetIds: targetIds)
        )
    }

    public func query(
        adProductFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdProductFilter,
        account: String,
        adGroupIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetAdGroupIdFilter? = nil,
        campaignIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetCampaignIdFilter? = nil,
        marketplaceScopeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMarketplaceScopeFilter? = nil,
        matchTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetMatchTypeFilter? = nil,
        maxResults: Int32? = nil,
        negativeFilter: Amazon.Ads.Sponsored.Products.Global.TargetNegativeFilter? = nil,
        nextToken: String? = nil,
        productIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetProductIdFilter? = nil,
        stateFilter: Amazon.Ads.Sponsored.Products.Global.TargetStateFilter? = nil,
        targetIdFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetIdFilter? = nil,
        targetTypeFilter: Amazon.Ads.Sponsored.Products.Global.TargetTargetTypeFilter? = nil
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetSuccessResponse {
        try await self.contract.targets.query(
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.QueryHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Query(
                adProductFilter: adProductFilter,
                adGroupIdFilter: adGroupIdFilter,
                campaignIdFilter: campaignIdFilter,
                marketplaceScopeFilter: marketplaceScopeFilter,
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
        targets: [Amazon.Ads.Sponsored.Products.Global.TargetUpdate],
        account: String
    ) async throws(Amazon.Ads.Sponsored.Products.Global.Failure) -> Amazon.Ads.Sponsored.Products.Global.TargetMultiStatusResponseWithPartialErrors {
        try await self.contract.targets.update(
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.UpdateHeaders(account: account),
            AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Request.Update(targets: targets)
        )
    }
}
