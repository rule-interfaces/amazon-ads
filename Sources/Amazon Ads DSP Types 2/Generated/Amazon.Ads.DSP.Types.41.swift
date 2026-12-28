public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayPartTarget: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: Amazon.Ads.DSP.DayPartTarget.DayOfWeek
        @Named("timeOfDay")
        public var timeOfDay: Amazon.Ads.DSP.TimeOfDay

        public init(dayOfWeek: Amazon.Ads.DSP.DayPartTarget.DayOfWeek, timeOfDay: Amazon.Ads.DSP.TimeOfDay) {
            self.dayOfWeek = dayOfWeek
            self.timeOfDay = timeOfDay
        }
    }
}

extension Amazon.Ads.DSP.DayPartTarget.DayOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRIDAY": .friday
            case "MONDAY": .monday
            case "SATURDAY": .saturday
            case "SUNDAY": .sunday
            case "THURSDAY": .thursday
            case "TUESDAY": .tuesday
            case "WEDNESDAY": .wednesday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .friday: "FRIDAY"
        case .monday: "MONDAY"
        case .saturday: "SATURDAY"
        case .sunday: "SUNDAY"
        case .thursday: "THURSDAY"
        case .tuesday: "TUESDAY"
        case .wednesday: "WEDNESDAY"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DayPartTarget {
    public enum DayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case friday
        case monday
        case saturday
        case sunday
        case thursday
        case tuesday
        case wednesday
        case other(String)
    }
}
