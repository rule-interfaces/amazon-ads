#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Ads_HTTP_Client
    import Amazon_Login
    import Benchmark
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import OAuth
    import Testing
    import Time

    extension Allocations {
        @Test
        func `Client of Amazon Ads, signed in`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let login = Amazon.Login(
                in: .europe,
                as: try .init("client-invented"),
                secret: OAuth.Hidden(try .init("secret-invented")),
                over: network,
                wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            )
            let refresh = OAuth.Hidden(try IETF.RFC.`6749`.Token.Refresh("refresh-invented"))
            let store = OAuth.Store.Memory()
            // CEILING: the address, which is read from its text.
            Self.record("Amazon.Login.Region.advertising", expected: 2) { Benchmark.consume(Amazon.Login.Region.europe.advertising) }
            // CEILING: the address of the region, the identifier's header field, the kept token, and a client with a closure each for the origin,
            // the identifier and the token; each keeps the client beneath, so that the token reaches no other host.
            Self.record("Amazon.Ads.client(signedInBy:in:over:)", expected: 18) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Amazon.Ads.client(signedInBy: login, in: store, over: network))
                } catch {}
            }
            Self.record("Amazon.Ads.client(signedInBy:refreshing:over:)", expected: 19) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Amazon.Ads.client(signedInBy: login, refreshing: refresh, over: network))
                } catch {}
            }
        }
    }
#endif
