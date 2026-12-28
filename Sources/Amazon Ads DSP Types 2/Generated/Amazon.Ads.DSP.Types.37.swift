public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum GeoLocationUnion: Hashable, Sendable, JSON.Coded {
        indirect case radiusLocation(Amazon.Ads.DSP.GeoLocationUnion.RadiusLocation)
        indirect case smartLocation(Amazon.Ads.DSP.GeoLocationUnion.SmartLocation)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.GeoLocationUnion {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["radiusLocation"]) { return .radiusLocation(try Amazon.Ads.DSP.GeoLocationUnion.RadiusLocation.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["smartLocation"]) { return .smartLocation(try Amazon.Ads.DSP.GeoLocationUnion.SmartLocation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .radiusLocation(let value): try Amazon.Ads.DSP.GeoLocationUnion.RadiusLocation.coder.json(value)
                case .smartLocation(let value): try Amazon.Ads.DSP.GeoLocationUnion.SmartLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.GeoLocationUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadiusLocation: Hashable, Sendable, JSON.Coded {
        @Named("radiusLocation")
        public var radiusLocation: Amazon.Ads.DSP.RadiusLocation

        public init(radiusLocation: Amazon.Ads.DSP.RadiusLocation) {
            self.radiusLocation = radiusLocation
        }
    }
}

extension Amazon.Ads.DSP.GeoLocationUnion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartLocation: Hashable, Sendable, JSON.Coded {
        @Named("smartLocation")
        public var smartLocation: Amazon.Ads.DSP.SmartLocation

        public init(smartLocation: Amazon.Ads.DSP.SmartLocation) {
            self.smartLocation = smartLocation
        }
    }
}
