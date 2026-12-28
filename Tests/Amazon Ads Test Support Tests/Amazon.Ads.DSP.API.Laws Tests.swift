import Amazon_Ads_DSP
import Amazon_Ads_Test_Support
import Testing

@Suite struct `Amazon.Ads.DSP.API.Laws Tests` {}

extension `Amazon.Ads.DSP.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Amazon.Ads.DSP.API.Call = .targets(.delete(.init(account: "account-invented"), .init(targetIds: ["1"])))
        let api = Amazon.Ads.DSP.API(sending: { request in
            guard request.method == .post, request.target.reference == "/adsApi/v1/delete/targets" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .init(207), headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.Ads.DSP.API.router.request(for: call).target.reference == "/adsApi/v1/delete/targets")
        #expect(try Amazon.Ads.DSP.API.Laws.reads(call))
        #expect(try await Amazon.Ads.DSP.Path(api).targets.delete(.init(account: "account-invented"), .init(targetIds: ["1"])).success == nil)
    }
}
