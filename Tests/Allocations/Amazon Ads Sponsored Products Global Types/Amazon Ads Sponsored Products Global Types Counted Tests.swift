#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_Sponsored_Products_Global_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `A choice read from a stream of JSON`() {
            let alternatives = Amazon.Ads.Sponsored.Products.Global.Alternatives<Bool>(read: { _ in true }, write: { _ throws(JSON.Error) in try JSON.coder.parse("true") })
            let bytes: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Amazon.Ads.Sponsored.Products.Global.Alternatives.parse(_:)", expected: 0) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(&events))
                } catch {}
            }
        }

        @Test
        func `A campaign in a reply`() {
            let campaign = Amazon.Ads.Sponsored.Products.Global.Campaign(
                autoCreationSettings: .init(autoCreateTargets: false),
                budgets: [],
                campaignId: "1",
                creationDateTime: .init(text: "2026-12-28T00:00:00Z"),
                lastUpdatedDateTime: .init(text: "2026-12-28T00:00:00Z"),
                name: "invented",
                startDateTime: .init(text: "2026-12-28T00:00:00Z"),
                state: .paused
            )
            Self.record("Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusSuccess.init(campaign:index:)", expected: 0) {
                Benchmark.consume(Amazon.Ads.Sponsored.Products.Global.CampaignMultiStatusSuccess(campaign: campaign, index: 0))
            }
            Self.record("Amazon.Ads.Sponsored.Products.Global.CampaignPartialIndex.init(campaign:errors:index:)", expected: 0) {
                Benchmark.consume(Amazon.Ads.Sponsored.Products.Global.CampaignPartialIndex(campaign: campaign, errors: [], index: 0))
            }
        }
    }
#endif
