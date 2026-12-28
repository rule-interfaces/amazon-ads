public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConstituentIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.ConstituentIndexValue]

        public init(values: [Amazon.Ads.DSP.ConstituentIndexValue]) {
            self.values = values
        }
    }
}
