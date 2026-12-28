import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateIntegralAdScienceContextualAvoidance: Hashable, Sendable, JSON.Coded {
        @Named("avoidanceSegments")
        public var avoidanceSegments: [String]?

        public init(avoidanceSegments: [String]? = nil) {
            self.avoidanceSegments = avoidanceSegments
        }
    }
}
