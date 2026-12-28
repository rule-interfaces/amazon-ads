import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNewsGuardBrandGuardMisinformationSafety: Hashable, Sendable, JSON.Coded {
        @Named("avoidanceList")
        public var avoidanceList: [Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety.AvoidanceList]?

        public init(avoidanceList: [Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety.AvoidanceList]? = nil) {
            self.avoidanceList = avoidanceList
        }
    }
}

extension Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety.AvoidanceList {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AI_GENERATED_MFA": .aiGeneratedMfa
            case "BASIC_EXCLUDE": .basicExclude
            case "CLIMATE_MISINFORMATION": .climateMisinformation
            case "COVID_MISINFORMATION": .covidMisinformation
            case "ELECTION_MISINFORMATION": .electionMisinformation
            case "HEALTH_MISINFORMATION": .healthMisinformation
            case "HIGH_EXCLUDE": .highExclude
            case "ISRAEL_HAMAS_MISINFORMATION": .israelHamasMisinformation
            case "MAX_EXCLUDE": .maxExclude
            case "MISINFORMATION_SITES": .misinformationSites
            case "OPINIONATED_NEWS": .opinionatedNews
            case "QANON_MISINFORMATION": .qanonMisinformation
            case "UKRAINE_MISINFORMATION": .ukraineMisinformation
            case "VACCINE_MISINFORMATION": .vaccineMisinformation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGeneratedMfa: "AI_GENERATED_MFA"
        case .basicExclude: "BASIC_EXCLUDE"
        case .climateMisinformation: "CLIMATE_MISINFORMATION"
        case .covidMisinformation: "COVID_MISINFORMATION"
        case .electionMisinformation: "ELECTION_MISINFORMATION"
        case .healthMisinformation: "HEALTH_MISINFORMATION"
        case .highExclude: "HIGH_EXCLUDE"
        case .israelHamasMisinformation: "ISRAEL_HAMAS_MISINFORMATION"
        case .maxExclude: "MAX_EXCLUDE"
        case .misinformationSites: "MISINFORMATION_SITES"
        case .opinionatedNews: "OPINIONATED_NEWS"
        case .qanonMisinformation: "QANON_MISINFORMATION"
        case .ukraineMisinformation: "UKRAINE_MISINFORMATION"
        case .vaccineMisinformation: "VACCINE_MISINFORMATION"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety {
    public enum AvoidanceList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGeneratedMfa
        case basicExclude
        case climateMisinformation
        case covidMisinformation
        case electionMisinformation
        case healthMisinformation
        case highExclude
        case israelHamasMisinformation
        case maxExclude
        case misinformationSites
        case opinionatedNews
        case qanonMisinformation
        case ukraineMisinformation
        case vaccineMisinformation
        case other(String)
    }
}
