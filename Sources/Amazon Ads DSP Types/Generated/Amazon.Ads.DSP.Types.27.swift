public import Amazon_Ads_DSP_Types_1
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdMultiStatusSuccess: Hashable, Sendable, JSON.Coded {
        public var ad: Amazon.Ads.DSP.Ad
        public var index: Int32

        public init(ad: Amazon.Ads.DSP.Ad, index: Int32) {
            self.ad = ad
            self.index = index
        }
    }
}
