public import Amazon_Ads_DSP_Types

extension Amazon.Ads.DSP {
    public struct Path: Sendable {
        package let contract: AmazonAdsDSPContracts.API

        public init(_ api: AmazonAdsDSPContracts.API) { contract = api }
    }
}
