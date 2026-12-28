public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Point: Hashable, Sendable, JSON.Coded {
        public var x: Amazon.Ads.DSP.XPoint
        @Named("pointType")
        public var pointType: String?
        public var y: [Amazon.Ads.DSP.YPoint]?

        public init(x: Amazon.Ads.DSP.XPoint, pointType: String? = nil, y: [Amazon.Ads.DSP.YPoint]? = nil) {
            self.x = x
            self.pointType = pointType
            self.y = y
        }
    }
}
