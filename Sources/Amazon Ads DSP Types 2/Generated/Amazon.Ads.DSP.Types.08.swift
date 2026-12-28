public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateGeoLocationUnion: Hashable, Sendable, JSON.Coded {
        indirect case radiusLocation(Amazon.Ads.DSP.CreateGeoLocationUnion.RadiusLocation)
        indirect case smartLocation(Amazon.Ads.DSP.CreateGeoLocationUnion.SmartLocation)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateGeoLocationUnion {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["radiusLocation"]) { return .radiusLocation(try Amazon.Ads.DSP.CreateGeoLocationUnion.RadiusLocation.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["smartLocation"]) { return .smartLocation(try Amazon.Ads.DSP.CreateGeoLocationUnion.SmartLocation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .radiusLocation(let value): try Amazon.Ads.DSP.CreateGeoLocationUnion.RadiusLocation.coder.json(value)
                case .smartLocation(let value): try Amazon.Ads.DSP.CreateGeoLocationUnion.SmartLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateGeoLocationUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadiusLocation: Hashable, Sendable, JSON.Coded {
        @Named("radiusLocation")
        public var radiusLocation: Amazon.Ads.DSP.CreateRadiusLocation

        public init(radiusLocation: Amazon.Ads.DSP.CreateRadiusLocation) {
            self.radiusLocation = radiusLocation
        }
    }
}

extension Amazon.Ads.DSP.CreateGeoLocationUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartLocation: Hashable, Sendable, JSON.Coded {
        @Named("smartLocation")
        public var smartLocation: Amazon.Ads.DSP.CreateSmartLocation

        public init(smartLocation: Amazon.Ads.DSP.CreateSmartLocation) {
            self.smartLocation = smartLocation
        }
    }
}
