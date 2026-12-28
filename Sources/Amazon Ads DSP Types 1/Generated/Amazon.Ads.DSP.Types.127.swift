import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementTypeTarget: Hashable, Sendable, JSON.Coded {
        @Named("placementType")
        public let placementType: Amazon.Ads.DSP.PlacementTypeTarget.PlacementType

        public init() {
            self.placementType = .rewarded
        }

        private init(placementType: Amazon.Ads.DSP.PlacementTypeTarget.PlacementType) {
            self.placementType = placementType
        }
    }
}

extension Amazon.Ads.DSP.PlacementTypeTarget.PlacementType {
    public var description: String { rawValue }
}

extension Amazon.Ads.DSP.PlacementTypeTarget {
    public enum PlacementType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rewarded = "REWARDED"
    }
}
