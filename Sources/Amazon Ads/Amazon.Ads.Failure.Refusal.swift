public import Amazon
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import IETF_RFC_9110_Additional_Status_Codes
import JSON

extension Amazon.Ads.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Amazon.Ads.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.Ads.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.Ads.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Amazon.Ads.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Amazon.Ads.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        guard input.status == .tooManyRequests else {
            return .refused(input.status, code: explanation?.code, message: explanation?.message)
        }
        let seconds = input.headers[.retryAfter].first.flatMap { Int64($0.text) }
        return .throttled(retryAfter: seconds.map { .seconds($0) }, message: explanation?.message)
    }

    public func serialize(_ output: Amazon.Ads.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        let explanation: Amazon.Ads.Failure.Explanation
        switch output {
        case .refused(let status, let code, let message):
            buffer.status = status
            explanation = .init(code: code, message: message)

        case .throttled(let retryAfter, let message):
            buffer.status = .tooManyRequests
            if let retryAfter {
                buffer.headers.append(HTTP.Field(name: .retryAfter, value: .init(unchecked: Swift.String(retryAfter.components.seconds))))
            }
            explanation = .init(message: message)

        case .unreachable, .unreadable:
            throw .unprintable
        }
        guard explanation != .init() else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Amazon.Ads.Failure.Explanation.coder.serialize(explanation, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Amazon.Ads.Failure.Refusal: Swift.Equatable {}
extension Amazon.Ads.Failure.Refusal: Swift.Hashable {}
