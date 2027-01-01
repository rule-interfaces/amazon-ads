public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct ReservedTargetPricings: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var reservedTargetPricings: Amazon.Ads.Sponsored.Brands.Path.ReservedTargetPricings { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.ReservedTargetPricings {
    public func create(
        reservedTargetPricings: [Amazon.Ads.Sponsored.Brands.ReservedTargetPricingCreate],
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.ReservedTargetPricingMultiStatusResponse {
        try await self.contract.reservedTargetPricings.create(
            AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Request.Create(reservedTargetPricings: reservedTargetPricings)
        )
    }
}
