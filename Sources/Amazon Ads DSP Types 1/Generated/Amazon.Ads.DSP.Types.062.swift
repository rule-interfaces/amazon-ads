import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSmartLocation: Hashable, Sendable, JSON.Coded {
        @Named("locationIndexId")
        public var locationIndexId: String
        public var name: String
        @Named("maxIndexValuePercentile")
        public var maxIndexValuePercentile: Int32?
        @Named("minIndexValuePercentile")
        public var minIndexValuePercentile: Int32?

        public init(locationIndexId: String, name: String, maxIndexValuePercentile: Int32? = nil, minIndexValuePercentile: Int32? = nil) {
            self.locationIndexId = locationIndexId
            self.name = name
            self.maxIndexValuePercentile = maxIndexValuePercentile
            self.minIndexValuePercentile = minIndexValuePercentile
        }
    }
}
