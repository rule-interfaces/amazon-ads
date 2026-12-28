public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastValue: Hashable, Sendable, JSON.Coded {
        public var high: Double
        public var low: Double
        public var mean: Double

        public init(high: Double, low: Double, mean: Double) {
            self.high = high
            self.low = low
            self.mean = mean
        }
    }
}
