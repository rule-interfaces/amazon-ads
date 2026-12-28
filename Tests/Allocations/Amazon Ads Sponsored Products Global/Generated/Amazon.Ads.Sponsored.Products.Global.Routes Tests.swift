#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_Sponsored_Products_Global
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Create.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Create.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Query.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Query.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Update.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions.Update.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Create.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Query.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups.Update.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Create.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Query.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Ads.Update.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Create.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Create.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Delete.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Delete.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Query.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Update.route", expected: 2) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Update.route)
            }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Create.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Create.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Delete.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Query.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Query.route) }
            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Update.route", expected: 2) { Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Targets.Update.route) }
        }
    }
#endif
