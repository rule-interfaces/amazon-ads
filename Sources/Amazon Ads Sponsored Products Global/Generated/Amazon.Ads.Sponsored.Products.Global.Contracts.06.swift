public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonAdsSponsoredProductsGlobalContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var adExtensions: AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions { get }
            var adGroups: AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups { get }
            var ads: AmazonAdsSponsoredProductsGlobalContracts.API.Ads { get }
            var campaigns: AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns { get }
            var targets: AmazonAdsSponsoredProductsGlobalContracts.API.Targets { get }
        }
    }
}

extension AmazonAdsSponsoredProductsGlobalContracts.API: HTTP.Interface {}
