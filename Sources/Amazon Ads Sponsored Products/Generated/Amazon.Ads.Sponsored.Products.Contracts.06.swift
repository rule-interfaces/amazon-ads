public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonAdsSponsoredProductsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var adExtensions: AmazonAdsSponsoredProductsContracts.API.AdExtensions { get }
            var adGroups: AmazonAdsSponsoredProductsContracts.API.AdGroups { get }
            var ads: AmazonAdsSponsoredProductsContracts.API.Ads { get }
            var campaigns: AmazonAdsSponsoredProductsContracts.API.Campaigns { get }
            var targets: AmazonAdsSponsoredProductsContracts.API.Targets { get }
        }
    }
}

extension AmazonAdsSponsoredProductsContracts.API: HTTP.Interface {}
