#if HTTPClient
    import Amazon_Ads_HTTP_Client
    import Amazon_Ads_Sponsored_Products
    import Amazon_Login
    import Amazon_Login_Test_Support
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import OAuth
    import Testing
    import Time

    @Suite struct `Amazon.Ads.client Tests` {}

    extension `Amazon.Ads.client Tests` {
        actor Desk {
            private(set) var asked: [HTTP.Router.Request] = []

            func answer(_ request: HTTP.Router.Request) -> HTTP.Router.Response {
                asked.append(request)
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func login(in region: Amazon.Login.Region) throws -> Amazon.Login {
            try Amazon.Login.invented(
                in: region,
                granting: try .init(accessToken: .init("access-invented"), tokenType: .bearer, expiresIn: .seconds(3600)),
                wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            )
        }

        @Test(arguments: [
            (Amazon.Login.Region.america, "https://advertising-api.amazon.com"), (.europe, "https://advertising-api-eu.amazon.com"),
            (.east, "https://advertising-api-fe.amazon.com"),
        ])
        func `the region of the token decides the host, and each call has the token and the client's identifier`(
            region: Amazon.Login.Region,
            host: String
        ) async throws {
            let desk = Desk()
            let client = try Amazon.Ads.client(
                signedInBy: try Self.login(in: region),
                refreshing: OAuth.Hidden(.init("refresh-invented")),
                over: HTTP.Client.answered { request in await desk.answer(request) }
            )
            let ads = Amazon.Ads.Sponsored.Products.Path(Amazon.Ads.Sponsored.Products.API(over: client))

            _ = try await ads.campaigns.query(.init(profile: "1"), .init(adProductFilter: .init(include: ["SPONSORED_PRODUCTS"])))

            let request = try #require(await desk.asked.first)
            #expect(await desk.asked.count == 1)
            #expect(request.target.reference == "\(host)/adsApi/v1/query/campaigns")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer access-invented"])
            #expect(request.headers[Amazon.Ads.identifier].map(\.text) == ["client-invented"])
            #expect(request.headers[.init(unchecked: "Amazon-Advertising-API-Scope")].map(\.text) == ["1"])
        }

        @Test
        func `a call that does not reach Amazon is unreachable, and an answer that is not the call's is unreadable`() async throws {
            let silent = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }
            let garbled = HTTP.Client.answered { _ in .init(status: .ok, content: "<html>".utf8.map(Byte.init(bitPattern:))) }

            for (network, failure) in [(silent, Amazon.Ads.Failure.unreachable), (garbled, .unreadable)] {
                let ads = Amazon.Ads.Sponsored.Products.Path(Amazon.Ads.Sponsored.Products.API(over: network))

                await #expect(throws: failure) { _ = try await ads.ads.delete(.init(), .init(adIds: ["1"])) }
            }
        }

        @Test
        func `a token kept in a store signs the calls in`() async throws {
            let desk = Desk()
            let login = try Self.login(in: .europe)
            let store = OAuth.Store.Memory(try await login.token(by: .refresh(OAuth.Hidden(.init("refresh-invented")))))
            let client = try Amazon.Ads.client(signedInBy: login, in: store, over: HTTP.Client.answered { request in await desk.answer(request) })
            let ads = Amazon.Ads.Sponsored.Products.Path(Amazon.Ads.Sponsored.Products.API(over: client))

            _ = try await ads.ads.delete(.init(), .init(adIds: ["1"]))

            #expect(await desk.asked.first?.headers[.authorization].map(\.text) == ["Bearer access-invented"])
        }
    }
#endif
