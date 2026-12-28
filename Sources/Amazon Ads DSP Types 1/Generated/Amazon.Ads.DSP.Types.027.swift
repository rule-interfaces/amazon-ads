import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFrequency: Hashable, Sendable, JSON.Coded {
        @Named("eventMaxCount")
        public var eventMaxCount: Int32
        @Named("frequencyTargetingSetting")
        public var frequencyTargetingSetting: Amazon.Ads.DSP.CreateFrequency.FrequencyTargetingSetting
        @Named("timeCount")
        public var timeCount: Int32
        @Named("timeUnit")
        public var timeUnit: Amazon.Ads.DSP.CreateFrequency.TimeUnit

        public init(eventMaxCount: Int32, frequencyTargetingSetting: Amazon.Ads.DSP.CreateFrequency.FrequencyTargetingSetting, timeCount: Int32, timeUnit: Amazon.Ads.DSP.CreateFrequency.TimeUnit) {
            self.eventMaxCount = eventMaxCount
            self.frequencyTargetingSetting = frequencyTargetingSetting
            self.timeCount = timeCount
            self.timeUnit = timeUnit
        }
    }
}

extension Amazon.Ads.DSP.CreateFrequency.FrequencyTargetingSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOUSEHOLD": .household
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .household: "HOUSEHOLD"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateFrequency.TimeUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAYS": .days
            case "HOURS": .hours
            case "MINUTES": .minutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .days: "DAYS"
        case .hours: "HOURS"
        case .minutes: "MINUTES"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateFrequency {
    public enum FrequencyTargetingSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case household
        case user
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateFrequency {
    public enum TimeUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case days
        case hours
        case minutes
        case other(String)
    }
}
