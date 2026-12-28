import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRadiusLocation: Hashable, Sendable, JSON.Coded {
        @Named("pointOfInterestRadius")
        public var pointOfInterestRadius: Double
        public var units: Amazon.Ads.DSP.CreateRadiusLocation.Units
        public var coordinates: Amazon.Ads.DSP.CreateGeoLocationCoordinates?
        @Named("pointOfInterestAddress")
        public var pointOfInterestAddress: String?

        public init(
            pointOfInterestRadius: Double,
            units: Amazon.Ads.DSP.CreateRadiusLocation.Units,
            coordinates: Amazon.Ads.DSP.CreateGeoLocationCoordinates? = nil,
            pointOfInterestAddress: String? = nil
        ) {
            self.pointOfInterestRadius = pointOfInterestRadius
            self.units = units
            self.coordinates = coordinates
            self.pointOfInterestAddress = pointOfInterestAddress
        }
    }
}

extension Amazon.Ads.DSP.CreateRadiusLocation.Units {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KILOMETERS": .kilometers
            case "MILES": .miles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kilometers: "KILOMETERS"
        case .miles: "MILES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateRadiusLocation {
    public enum Units: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kilometers
        case miles
        case other(String)
    }
}
