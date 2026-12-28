public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.DirectIndexValue]

        public init(values: [Amazon.Ads.DSP.DirectIndexValue]) {
            self.values = values
        }
    }
}
