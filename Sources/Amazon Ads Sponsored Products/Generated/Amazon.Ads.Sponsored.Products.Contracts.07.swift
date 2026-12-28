public import Amazon_Ads_Sponsored_Products_Types

extension Amazon.Ads.Sponsored.Products {
    public struct Path: Sendable {
        package let contract: AmazonAdsSponsoredProductsContracts.API

        public init(_ api: AmazonAdsSponsoredProductsContracts.API) { contract = api }
    }
}
