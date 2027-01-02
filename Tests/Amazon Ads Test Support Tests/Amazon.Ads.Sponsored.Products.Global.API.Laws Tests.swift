import Amazon_Ads_Sponsored_Products_Global
import Amazon_Ads_Test_Support
import Testing

@Suite struct `Amazon.Ads.Sponsored.Products.Global.API.Laws Tests` {}

extension `Amazon.Ads.Sponsored.Products.Global.API.Laws Tests` {
    @Test
    func `the router reads back the call that deletes a target`() throws {
        let call: Amazon.Ads.Sponsored.Products.Global.API.Call = .targets(.delete(.init(account: "account-invented"), .init(targetIds: ["1"])))

        #expect(try Amazon.Ads.Sponsored.Products.Global.API.Laws.reads(call))
    }
}
