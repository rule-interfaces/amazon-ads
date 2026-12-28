import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIntegralAdScienceContextualTargeting: Hashable, Sendable, JSON.Coded {
        @Named("topicalSegments")
        public var topicalSegments: [String]?
        @Named("verticalSegments")
        public var verticalSegments: [String]?

        public init(topicalSegments: [String]? = nil, verticalSegments: [String]? = nil) {
            self.topicalSegments = topicalSegments
            self.verticalSegments = verticalSegments
        }
    }
}
