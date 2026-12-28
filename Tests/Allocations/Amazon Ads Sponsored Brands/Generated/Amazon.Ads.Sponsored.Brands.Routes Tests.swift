#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_Sponsored_Brands
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdExtensions.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdGroups.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdGroups.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdGroups.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdGroups.Delete.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdGroups.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdGroups.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdGroups.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdGroups.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Ads.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Ads.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Ads.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Ads.Delete.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Ads.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Ads.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Ads.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Ads.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Create.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Create.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Delete.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Delete.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Query.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets.Query.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Create.route", expected: 3) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Delete.route", expected: 3) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Delete.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Query.route", expected: 3) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Update.route", expected: 3) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Create.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings.Create.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Campaigns.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Campaigns.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Delete.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Campaigns.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Campaigns.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Campaigns.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Create.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations.Create.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Recommendations.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Recommendations.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Create.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings.Create.route)
            }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Targets.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Targets.Create.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Targets.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Targets.Delete.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Targets.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Targets.Query.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.Targets.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.Targets.Update.route) }
            Self.record("AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Query.route", expected: 3) {
                Benchmark.consume(AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes.Query.route)
            }
        }
    }
#endif
