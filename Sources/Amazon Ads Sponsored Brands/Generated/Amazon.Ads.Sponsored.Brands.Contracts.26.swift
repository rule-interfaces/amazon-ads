public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct RecommendationTypes: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var recommendationTypes: Amazon.Ads.Sponsored.Brands.Path.RecommendationTypes { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.RecommendationTypes {
    public func query(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.QueryHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Request.Query
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.RecommendationTypeSuccessResponse {
        try await self.contract.recommendationTypes.query(headers, request)
    }
}
