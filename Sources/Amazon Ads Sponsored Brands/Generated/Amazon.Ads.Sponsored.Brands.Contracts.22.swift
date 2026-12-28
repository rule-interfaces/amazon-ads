public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands.Path {
    public struct KeywordReservationValidations: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API
    }
}

extension Amazon.Ads.Sponsored.Brands.Path {
    public var keywordReservationValidations: Amazon.Ads.Sponsored.Brands.Path.KeywordReservationValidations { .init(contract: contract) }
}

extension Amazon.Ads.Sponsored.Brands.Path.KeywordReservationValidations {
    public func create(
        _ headers: AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.CreateHeaders,
        _ request: AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Request.Create
    ) async throws(Amazon.Ads.Sponsored.Brands.Failure) -> Amazon.Ads.Sponsored.Brands.KeywordReservationValidationMultiStatusResponse {
        try await self.contract.keywordReservationValidations.create(headers, request)
    }
}
