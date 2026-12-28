public import Amazon_Ads_Sponsored_Brands_Types

extension Amazon.Ads.Sponsored.Brands {
    public struct Path: Sendable {
        package let contract: AmazonAdsSponsoredBrandsContracts.API

        public init(_ api: AmazonAdsSponsoredBrandsContracts.API) { contract = api }
    }
}
