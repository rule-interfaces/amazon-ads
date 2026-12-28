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
        _ headers: AmazonAdsSponsoredBrandsContracts.API.Recommendations.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.Recommendations.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.RecommendationMultiStatusResponse {
        try await self.contract.recommendations.create(headers, request)
    }
}
