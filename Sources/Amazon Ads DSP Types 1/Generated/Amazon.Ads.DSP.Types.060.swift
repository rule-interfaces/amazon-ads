import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGoalSettings: Hashable, Sendable, JSON.Coded {
        public var kpi: Amazon.Ads.DSP.UpdateGoalSettings.Kpi?
        @Named("kpiValue")
        public var kpiValue: Double?

        public init(kpi: Amazon.Ads.DSP.UpdateGoalSettings.Kpi? = nil, kpiValue: Double? = nil) {
            self.kpi = kpi
            self.kpiValue = kpiValue
        }
    }
}

extension Amazon.Ads.DSP.UpdateGoalSettings.Kpi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICK_THROUGH_RATE": .clickThroughRate
            case "COMBINED_RETURN_ON_AD_SPEND": .combinedReturnOnAdSpend
            case "COST_PER_ACTION": .costPerAction
            case "COST_PER_CLICK": .costPerClick
            case "COST_PER_CONVERSION_OFF_AMAZON": .costPerConversionOffAmazon
            case "COST_PER_DETAIL_PAGE_VIEW": .costPerDetailPageView
            case "COST_PER_FIRST_APP_OPEN": .costPerFirstAppOpen
            case "COST_PER_INSTALL": .costPerInstall
            case "COST_PER_SIGN_UP": .costPerSignUp
            case "COST_PER_VIDEO_COMPLETION": .costPerVideoCompletion
            case "DETAIL_PAGE_VIEW_RATE": .detailPageViewRate
            case "FREQUENCY_AVERAGE": .frequencyAverage
            case "REACH": .reach
            case "RETURN_ON_AD_SPEND": .returnOnAdSpend
            case "ROAS": .roas
            case "ROAS_COMBINED": .roasCombined
            case "ROAS_PROMOTED": .roasPromoted
            case "TOTAL_RETURN_ON_AD_SPEND": .totalReturnOnAdSpend
            case "VIDEO_COMPLETION_RATE": .videoCompletionRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clickThroughRate: "CLICK_THROUGH_RATE"
        case .combinedReturnOnAdSpend: "COMBINED_RETURN_ON_AD_SPEND"
        case .costPerAction: "COST_PER_ACTION"
        case .costPerClick: "COST_PER_CLICK"
        case .costPerConversionOffAmazon: "COST_PER_CONVERSION_OFF_AMAZON"
        case .costPerDetailPageView: "COST_PER_DETAIL_PAGE_VIEW"
        case .costPerFirstAppOpen: "COST_PER_FIRST_APP_OPEN"
        case .costPerInstall: "COST_PER_INSTALL"
        case .costPerSignUp: "COST_PER_SIGN_UP"
        case .costPerVideoCompletion: "COST_PER_VIDEO_COMPLETION"
        case .detailPageViewRate: "DETAIL_PAGE_VIEW_RATE"
        case .frequencyAverage: "FREQUENCY_AVERAGE"
        case .reach: "REACH"
        case .returnOnAdSpend: "RETURN_ON_AD_SPEND"
        case .roas: "ROAS"
        case .roasCombined: "ROAS_COMBINED"
        case .roasPromoted: "ROAS_PROMOTED"
        case .totalReturnOnAdSpend: "TOTAL_RETURN_ON_AD_SPEND"
        case .videoCompletionRate: "VIDEO_COMPLETION_RATE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.UpdateGoalSettings {
    public enum Kpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickThroughRate
        case combinedReturnOnAdSpend
        case costPerAction
        case costPerClick
        case costPerConversionOffAmazon
        case costPerDetailPageView
        case costPerFirstAppOpen
        case costPerInstall
        case costPerSignUp
        case costPerVideoCompletion
        case detailPageViewRate
        case frequencyAverage
        case reach
        case returnOnAdSpend
        case roas
        case roasCombined
        case roasPromoted
        case totalReturnOnAdSpend
        case videoCompletionRate
        case other(String)
    }
}
