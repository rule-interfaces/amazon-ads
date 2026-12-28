import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("messageParameters")
        public var messageParameters: [String]?
        @Named("warningLevel")
        public var warningLevel: Int32?

        public init(code: String, message: String, adGroupIds: [String]? = nil, messageParameters: [String]? = nil, warningLevel: Int32? = nil) {
            self.code = code
            self.message = message
            self.adGroupIds = adGroupIds
            self.messageParameters = messageParameters
            self.warningLevel = warningLevel
        }
    }
}
