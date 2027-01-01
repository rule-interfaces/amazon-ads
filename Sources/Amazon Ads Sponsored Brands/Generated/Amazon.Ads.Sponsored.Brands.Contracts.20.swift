public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct BrandedKeywordsPricings: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var brandedKeywordsPricings: Amazon.Ads.Sponsored.Brands.Path.BrandedKeywordsPricings { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.BrandedKeywordsPricings {
    public func create(
        brandedKeywordsPricings: [Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingCreate]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingMultiStatusResponse {
        try await self.contract.brandedKeywordsPricings.create(
            AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.Create(brandedKeywordsPricings: brandedKeywordsPricings)
        )
    }
}
