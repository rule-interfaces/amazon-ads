public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateVideoCallToAction: Hashable, Sendable, JSON.Coded {
        indirect case clickToUrlVideoCallToActionSettings(Amazon.Ads.DSP.CreateVideoCallToAction.ClickToUrlVideoCallToActionSettings)
        indirect case learnMoreVideoCallToActionSettings(Amazon.Ads.DSP.CreateVideoCallToAction.LearnMoreVideoCallToActionSettings)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateVideoCallToAction {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["clickToUrlVideoCallToActionSettings"]) {
                    return .clickToUrlVideoCallToActionSettings(try Amazon.Ads.DSP.CreateVideoCallToAction.ClickToUrlVideoCallToActionSettings.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["learnMoreVideoCallToActionSettings"]) {
                    return .learnMoreVideoCallToActionSettings(try Amazon.Ads.DSP.CreateVideoCallToAction.LearnMoreVideoCallToActionSettings.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickToUrlVideoCallToActionSettings(let value): try Amazon.Ads.DSP.CreateVideoCallToAction.ClickToUrlVideoCallToActionSettings.coder.json(value)
                case .learnMoreVideoCallToActionSettings(let value): try Amazon.Ads.DSP.CreateVideoCallToAction.LearnMoreVideoCallToActionSettings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateVideoCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToUrlVideoCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickToUrlVideoCallToActionSettings")
        public var clickToUrlVideoCallToActionSettings: Amazon.Ads.DSP.CreateClickToUrlVideoCallToActionSettings

        public init(clickToUrlVideoCallToActionSettings: Amazon.Ads.DSP.CreateClickToUrlVideoCallToActionSettings) {
            self.clickToUrlVideoCallToActionSettings = clickToUrlVideoCallToActionSettings
        }
    }
}

extension Amazon.Ads.DSP.CreateVideoCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LearnMoreVideoCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("learnMoreVideoCallToActionSettings")
        public var learnMoreVideoCallToActionSettings: Amazon.Ads.DSP.CreateLearnMoreVideoCallToActionSettings

        public init(learnMoreVideoCallToActionSettings: Amazon.Ads.DSP.CreateLearnMoreVideoCallToActionSettings) {
            self.learnMoreVideoCallToActionSettings = learnMoreVideoCallToActionSettings
        }
    }
}
