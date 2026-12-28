public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.CreateDirectIndexValue]

        public init(values: [Amazon.Ads.DSP.CreateDirectIndexValue]) {
            self.values = values
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConstituentIndexValues: Hashable, Sendable, JSON.Coded {
        public var values: [Amazon.Ads.DSP.CreateConstituentIndexValue]

        public init(values: [Amazon.Ads.DSP.CreateConstituentIndexValue]) {
            self.values = values
        }
    }
}
