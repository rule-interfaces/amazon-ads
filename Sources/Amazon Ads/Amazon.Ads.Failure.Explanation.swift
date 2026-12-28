public import Amazon
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Swift.String?
        public var message: Swift.String?

        public init(code: Swift.String? = nil, message: Swift.String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
