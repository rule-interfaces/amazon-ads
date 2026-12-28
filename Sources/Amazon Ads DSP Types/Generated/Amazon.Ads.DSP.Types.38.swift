public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var index: Int32
        public var target: Amazon.Ads.DSP.Target

        public init(index: Int32, target: Amazon.Ads.DSP.Target) {
            self.index = index
            self.target = target
        }
    }
}
