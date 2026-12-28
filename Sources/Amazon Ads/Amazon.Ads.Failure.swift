public import Amazon
public import IETF_RFC_9110

extension Amazon.Ads {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Swift.String?, message: Swift.String?)
        case throttled(retryAfter: Duration?, message: Swift.String?)
        case unreachable
        case unreadable
    }
}
