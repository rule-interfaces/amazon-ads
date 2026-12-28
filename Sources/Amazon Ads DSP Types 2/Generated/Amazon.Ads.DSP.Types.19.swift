public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDirectIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.CreateDirectIndexValue]?

        public init(values: [Amazon.Ads.DSP.CreateDirectIndexValue]? = nil) {
            self.values = values
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConstituentIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.CreateConstituentIndexValue]?

        public init(values: [Amazon.Ads.DSP.CreateConstituentIndexValue]? = nil) {
            self.values = values
        }
    }
}
