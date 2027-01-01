public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct Recommendations: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var recommendations: Amazon.Ads.Sponsored.Brands.Path.Recommendations { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.Recommendations {
    public func create(
        recommendations: [Amazon.Ads.Sponsored.Brands.RecommendationCreate]? = nil,
        account: String? = nil,
        profile: String? = nil
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.RecommendationMultiStatusResponse {
        try await self.contract.recommendations.create(
            AmazonAdsSponsoredBrandsContracts.API.Recommendations.Request.CreateHeaders(account: account, profile: profile),
            AmazonAdsSponsoredBrandsContracts.API.Recommendations.Request.Create(recommendations: recommendations)
        )
    }
}
