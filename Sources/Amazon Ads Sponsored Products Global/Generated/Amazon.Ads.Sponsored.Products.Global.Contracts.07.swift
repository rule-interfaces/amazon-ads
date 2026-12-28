public import Amazon_Ads_Sponsored_Products_Global_Types

extension Amazon.Ads.Sponsored.Products.Global {
    public struct Path: Sendable {
        package let contract: AmazonAdsSponsoredProductsGlobalContracts.API

        public init(_ api: AmazonAdsSponsoredProductsGlobalContracts.API) { contract = api }
    }
}
