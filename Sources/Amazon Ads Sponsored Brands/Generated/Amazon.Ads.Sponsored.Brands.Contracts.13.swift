public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonAdsSponsoredBrandsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var adExtensions: AmazonAdsSponsoredBrandsContracts.API.AdExtensions { get }
            var adGroups: AmazonAdsSponsoredBrandsContracts.API.AdGroups { get }
            var ads: AmazonAdsSponsoredBrandsContracts.API.Ads { get }
            var advertisingDealTargets: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets { get }
            var advertisingDeals: AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals { get }
            var brandedKeywordsPricings: AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings { get }
            var campaigns: AmazonAdsSponsoredBrandsContracts.API.Campaigns { get }
            var keywordReservationValidations: AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations { get }
            var recommendations: AmazonAdsSponsoredBrandsContracts.API.Recommendations { get }
            var reservedTargetPricings: AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings { get }
            var targets: AmazonAdsSponsoredBrandsContracts.API.Targets { get }
            var recommendationTypes: AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes { get }
        }
    }
}

extension AmazonAdsSponsoredBrandsContracts.API: HTTP.Interface {}
