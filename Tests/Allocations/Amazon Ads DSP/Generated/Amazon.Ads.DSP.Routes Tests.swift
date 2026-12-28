#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_DSP
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonAdsDSPContracts.API.Commitments.List.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Commitments.List.route) }
            Self.record("AmazonAdsDSPContracts.API.Commitments.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Commitments.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.Commitments.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Commitments.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.Commitments.Retrieve.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Commitments.Retrieve.route) }
            Self.record("AmazonAdsDSPContracts.API.Commitments.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Commitments.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.AdAssociations.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdAssociations.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.AdAssociations.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdAssociations.Delete.route) }
            Self.record("AmazonAdsDSPContracts.API.AdAssociations.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdAssociations.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.AdAssociations.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdAssociations.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.AdGroups.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdGroups.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.AdGroups.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdGroups.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.AdGroups.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.AdGroups.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.Ads.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Ads.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.Ads.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Ads.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.Ads.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Ads.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.Campaigns.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Campaigns.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.Campaigns.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Campaigns.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.Campaigns.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Campaigns.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.GeoLocations.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.GeoLocations.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.LocationIndexes.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.LocationIndexes.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.LocationIndexes.List.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.LocationIndexes.List.route) }
            Self.record("AmazonAdsDSPContracts.API.LocationIndexes.Retrieve.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.LocationIndexes.Retrieve.route) }
            Self.record("AmazonAdsDSPContracts.API.LocationIndexes.Update.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.LocationIndexes.Update.route) }
            Self.record("AmazonAdsDSPContracts.API.Targets.Create.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Targets.Create.route) }
            Self.record("AmazonAdsDSPContracts.API.Targets.Delete.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Targets.Delete.route) }
            Self.record("AmazonAdsDSPContracts.API.Targets.Query.route", expected: 2) { Benchmark.consume(AmazonAdsDSPContracts.API.Targets.Query.route) }
            Self.record("AmazonAdsDSPContracts.API.CampaignForecasts.Retrieve.route", expected: 3) { Benchmark.consume(AmazonAdsDSPContracts.API.CampaignForecasts.Retrieve.route) }
            Self.record("AmazonAdsDSPContracts.API.CommitmentSpends.Retrieve.route", expected: 3) { Benchmark.consume(AmazonAdsDSPContracts.API.CommitmentSpends.Retrieve.route) }
        }
    }
#endif
