import Amazon_Ads
import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.Ads.Failure Tests` {}

extension `Amazon.Ads.Failure Tests` {
    static func failure(_ status: Int, _ body: String = "", retryAfter: String? = nil) throws -> Amazon.Ads.Failure {
        var response = HTTP.Router.Response(
            status: .init(status),
            headers: .init(retryAfter.map { [HTTP.Field(name: .retryAfter, value: .init(unchecked: $0))] } ?? []),
            content: body.utf8.map(Byte.init(bitPattern:))
        )
        return try Amazon.Ads.Failure.refusal.parse(&response)
    }

    @Test
    func `a call over the rate says how long to wait`() throws {
        let body = #"{"code":"TOO_MANY_REQUESTS","message":"Slow down"}"#

        #expect(try Self.failure(429, body, retryAfter: "3") == .throttled(retryAfter: .seconds(3), message: "Slow down"))
        #expect(try Self.failure(429) == .throttled(retryAfter: nil, message: nil))
    }

    @Test
    func `another refusal gives Amazon's code and message`() throws {
        #expect(try Self.failure(403, #"{"code":"FORBIDDEN","message":"No"}"#) == .refused(.forbidden, code: "FORBIDDEN", message: "No"))
        #expect(try Self.failure(502, "<html>") == .refused(.badGateway, code: nil, message: nil))
    }

    @Test
    func `a success is no failure`() {
        #expect(throws: HTTP.Router.Error.self) { try Self.failure(207) }
    }

    @Test(arguments: [
        Amazon.Ads.Failure.refused(.notFound, code: "NOT_FOUND", message: "No"), .refused(.unauthorized, code: nil, message: nil),
        .throttled(retryAfter: .seconds(3), message: "Slow down"), .throttled(retryAfter: nil, message: nil),
    ])
    func `a refusal is written as it is read`(failure: Amazon.Ads.Failure) throws {
        var response = HTTP.Router.Response(status: .ok)
        try Amazon.Ads.Failure.refusal.serialize(failure, into: &response)

        #expect(try Amazon.Ads.Failure.refusal.parse(&response) == failure)
    }
}
