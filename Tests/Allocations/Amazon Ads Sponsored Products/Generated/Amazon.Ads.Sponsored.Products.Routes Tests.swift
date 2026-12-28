#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_Sponsored_Products
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdExtensions.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdExtensions.Create.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdExtensions.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdExtensions.Query.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdExtensions.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdExtensions.Update.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdGroups.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdGroups.Create.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdGroups.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdGroups.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdGroups.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdGroups.Query.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.AdGroups.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.AdGroups.Update.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Ads.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Ads.Create.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Ads.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Ads.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Ads.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Ads.Query.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Ads.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Ads.Update.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Campaigns.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Campaigns.Create.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Campaigns.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Campaigns.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Campaigns.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Campaigns.Query.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Campaigns.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Campaigns.Update.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Targets.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Targets.Create.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Targets.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Targets.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Targets.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Targets.Query.route) }
            Self.record("AmazonAdsSponsoredProductsContracts.API.Targets.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsContracts.API.Targets.Update.route) }
        }
    }
#endif
