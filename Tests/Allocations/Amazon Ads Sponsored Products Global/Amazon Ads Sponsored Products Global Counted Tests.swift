#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_Sponsored_Products_Global
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `A new campaign`() {
            let campaigns = [
                Amazon.Ads.Sponsored.Products.Global.CampaignCreate(
                    autoCreationSettings: .init(autoCreateTargets: false),
                    budgets: [],
                    name: "invented",
                    startDateTime: .init(text: "2026-12-28T00:00:00Z"),
                    state: .paused
                )
            ]
            let headers = AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.CreateHeaders(account: "account-invented")
            let request = AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create(campaigns: campaigns)
            let answer = "{}".utf8.map(Byte.init(bitPattern:))
            let api = Amazon.Ads.Sponsored.Products.Global.API(sending: { _ in HTTP.Router.Response(status: .init(207), headers: [], content: answer) })
            let path = Amazon.Ads.Sponsored.Products.Global.Path(api).campaigns

            Self.record("AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create.init(campaigns:)", expected: 0) {
                Benchmark.consume(AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns.Request.Create(campaigns: campaigns))
            }
            Self.record(
                "Amazon.Ads.Sponsored.Products.Global.Path.Campaigns.create(campaigns:account:)",
                within: {
                    do throws(Amazon.Ads.Sponsored.Products.Global.Failure) { Benchmark.consume(try await api.campaigns.create(headers, request)) } catch {}
                },
                {
                    do throws(Amazon.Ads.Sponsored.Products.Global.Failure) { Benchmark.consume(try await path.create(campaigns: campaigns, account: "account-invented")) } catch {}
                }
            )
        }
    }
#endif
