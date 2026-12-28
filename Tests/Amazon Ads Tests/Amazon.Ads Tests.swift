import Amazon_Ads_DSP
import Amazon_Ads_Sponsored_Brands
import Amazon_Ads_Sponsored_Products
import Amazon_Ads_Sponsored_Products_Global
import Amazon_Ads_Test_Support
import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Amazon.Ads Tests` {}

extension `Amazon.Ads Tests` {
    static func json(_ text: String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func text(_ request: HTTP.Router.Request) -> String {
        String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func leaves(_ json: JSON, at place: String = "") throws(JSON.Error) -> [String: JSON] {
        if json.isNumber, let number = JSON.number(try Double.coder.parse(json: json)) { return [place: number] }
        let members = json.object ?? json.array?.enumerated().map { (key: "\($0.offset)", value: $0.element) }
        guard let members, !members.isEmpty else { return [place: json] }
        var all: [String: JSON] = [:]
        for member in members { all.merge(try leaves(member.value, at: "\(place)/\(member.key)")) { first, _ in first } }
        return all
    }

    static func keeps<Value: JSON.Coded>(_ type: Value.Type, _ example: String) throws {
        let given = try json(example)
        let value = try Value.coder.parse(json: given)
        #expect(try leaves(Value.coder.json(value)) == leaves(given))
    }

    @Test
    func `a new campaign for Sponsored Products is a whole request, with the account and the profile`() throws {
        let campaign = Amazon.Ads.Sponsored.Products.CampaignCreate(
            autoCreationSettings: .init(autoCreateTargets: false),
            budgets: [.init(budgetValue: .init(monetaryBudgetValue: .init(monetaryBudget: .init(value: 10))))],
            name: "invented",
            startDateTime: .init(text: "2026-12-28T00:00:00Z"),
            state: .paused
        )
        let call = Amazon.Ads.Sponsored.Products.API.Call.campaigns(.create(.init(account: "account-invented", profile: "1"), .init(campaigns: [campaign])))
        let sent = try Amazon.Ads.Sponsored.Products.API.router.request(for: call)
        let body =
            #"{"campaigns":[{"adProduct":"SPONSORED_PRODUCTS","autoCreationSettings":{"autoCreateTargets":false},"budgets":[{"budgetType":"MONETARY","budgetValue":{"monetaryBudgetValue":{"monetaryBudget":{"value":10.0}}},"recurrenceTimePeriod":"DAILY"}],"marketplaceScope":"SINGLE_MARKETPLACE","name":"invented","startDateTime":"2026-12-28T00:00:00Z","state":"PAUSED"}]}"#

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/adsApi/v1/create/campaigns")
        #expect(sent.headers[.init(unchecked: "Amazon-Ads-AccountId")].map(\.text) == ["account-invented"])
        #expect(sent.headers[.init(unchecked: "Amazon-Advertising-API-Scope")].map(\.text) == ["1"])
        #expect(sent.headers[.contentType].map(\.text) == ["application/json"])
        #expect(try Self.leaves(Self.json(Self.text(sent))) == Self.leaves(Self.json(body)))
        #expect(try Amazon.Ads.Sponsored.Products.API.Laws.reads(call))
    }

    @Test
    func `one address is a call of each product, each with its own types`() throws {
        let addresses = [
            try Amazon.Ads.DSP.API.router.request(for: .ads(.query(.init(account: "a"), .init(adProductFilter: .init(include: ["AMAZON_DSP"]))))),
            try Amazon.Ads.Sponsored.Brands.API.router.request(for: .ads(.query(.init(), .init(adProductFilter: .init(include: ["SPONSORED_BRANDS"]))))),
            try Amazon.Ads.Sponsored.Products.API.router.request(for: .ads(.query(.init(), .init(adProductFilter: .init(include: ["SPONSORED_PRODUCTS"]))))),
            try Amazon.Ads.Sponsored.Products.Global.API.router.request(
                for: .ads(.query(.init(account: "a"), .init(adProductFilter: .init(include: ["SPONSORED_PRODUCTS"]))))
            ),
        ]

        #expect(addresses.map(\.target.reference) == Array(repeating: "/adsApi/v1/query/ads", count: 4))
        #expect(Set(addresses.map(Self.text)).count == 3)
    }

    @Test
    func `a call that only one product has keeps the product at the end of its address`() throws {
        let deal = Amazon.Ads.Sponsored.Brands.API.Call.advertisingDeals(.query(.init(), .init()))
        let forecast = Amazon.Ads.DSP.API.Call.commitments(.list(.init(maxResults: 5)))

        #expect(try Amazon.Ads.Sponsored.Brands.API.router.request(for: deal).target.reference == "/adsApi/v1/query/advertisingDeals/sb")
        #expect(try Amazon.Ads.DSP.API.router.request(for: forecast).target.reference == "/adsApi/v1/commitments/dsp?maxResults=5")
        #expect(try Amazon.Ads.Sponsored.Brands.API.Laws.reads(deal))
        #expect(try Amazon.Ads.DSP.API.Laws.reads(forecast))
    }

    @Test
    func `the locations of a manager account are asked for with its own header`() throws {
        let sent = try Amazon.Ads.DSP.API.router.request(for: .locationIndexes(.list(.init(nextToken: "n"), .init(manager: "manager-invented"))))

        #expect(sent.method == .get)
        #expect(sent.target.reference == "/adsApi/v1/locationIndexes?nextToken=n")
        #expect(sent.headers[.init(unchecked: "Amazon-Ads-Manager-AccountId")].map(\.text) == ["manager-invented"])
        #expect(sent.headers[.init(unchecked: "Amazon-Ads-AccountId")].isEmpty)
    }

    @Test
    func `an answer tells which of the campaigns were made and why another was not`() async throws {
        let answer =
            #"{"success":[],"error":[{"index":1,"errors":[{"code":"BAD_REQUEST","message":"invented","fieldLocation":"campaigns[1].name"}]}]}"#
        let ads = Amazon.Ads.Sponsored.Products.Path(
            Amazon.Ads.Sponsored.Products.API(sending: { _ in
                HTTP.Router.Response(status: .init(207), headers: [], content: answer.utf8.map(Byte.init(bitPattern:)))
            })
        )
        let reply = try await ads.campaigns.delete(.init(), .init(campaignIds: ["1", "2"]))
        let error = try #require(reply.error?.first)

        #expect(reply.success?.isEmpty == true)
        #expect(error.index == 1)
        #expect(error.errors.first?.code == .badRequest)
    }

    @Test
    func `the examples of the description for locations are read and written back whole`() throws {
        let index = "518f53e3-1739-4644-8f9a-a0211a6188d0"
        try Self.keeps(
            AmazonAdsDSPContracts.API.GeoLocations.Request.Create.self,
            #"{"geoLocations":[{"location":{"radiusLocation":{"coordinates":{"latitude":38.897957,"longitude":-77.03656},"pointOfInterestAddress":"1600 Pennsylvania Ave NW, Washington, DC","pointOfInterestRadius":5,"units":"KILOMETERS"}}}]}"#
        )
        try Self.keeps(
            AmazonAdsDSPContracts.API.GeoLocations.Request.Create.self,
            #"{"geoLocations":[{"location":{"smartLocation":{"locationIndexId":"\#(index)","maxIndexValuePercentile":100,"minIndexValuePercentile":75,"name":"High-value customers"}}}]}"#
        )
        try Self.keeps(
            Amazon.Ads.DSP.GeoLocationMultiStatusResponse.self,
            #"{"error":[],"success":[{"geoLocation":{"geoLocationId":"XHvC","location":{"smartLocation":{"locationIndexId":"\#(index)","maxIndexValuePercentile":100,"minIndexValuePercentile":75,"name":"High-value customers"}}},"index":0}]}"#
        )
        try Self.keeps(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.Create.self,
            #"{"locationIndexes":[{"countryCode":"US","indexData":{"directIndexValues":{"values":[{"indexValue":42,"postalCode":"80202"},{"indexValue":72,"postalCode":"80301"}]}},"indexName":"test index name"}]}"#
        )
        try Self.keeps(AmazonAdsDSPContracts.API.LocationIndexes.Request.Retrieve.self, #"{"indexIds":["\#(index)"]}"#)
        try Self.keeps(
            AmazonAdsDSPContracts.API.LocationIndexes.Request.Update.self,
            #"{"locationIndexes":[{"indexData":{"directIndexValues":{"values":[{"indexValue":55,"postalCode":"80202"}]}},"indexId":"\#(index)"}]}"#
        )
        try Self.keeps(
            Amazon.Ads.DSP.LocationIndexMultiStatusResponse.self,
            #"{"error":[],"success":[{"index":0,"locationIndex":{"countryCode":"US","creationDateTime":"2025-09-22T22:24:46.229162573Z","indexId":"\#(index)","indexName":"test index name","lastUpdatedDateTime":"2025-09-23T10:00:00.000000000Z","status":"PENDING"}}]}"#
        )
    }
}
