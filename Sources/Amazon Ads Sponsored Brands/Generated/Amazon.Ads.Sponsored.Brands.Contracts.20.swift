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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.BrandedKeywordsPricingMultiStatusResponse {
        try await self.contract.brandedKeywordsPricings.create(headers, request)
    }
}
