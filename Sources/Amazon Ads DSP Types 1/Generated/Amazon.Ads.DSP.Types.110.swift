import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTimeOfDay: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: String
        @Named("startTime")
        public var startTime: String

        public init(endTime: String, startTime: String) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}
