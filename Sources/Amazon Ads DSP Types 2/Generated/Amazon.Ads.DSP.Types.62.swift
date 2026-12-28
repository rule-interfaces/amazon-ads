public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum DisplayCallToAction: Hashable, Sendable, JSON.Coded {
        indirect case clickToAppDisplayCallToActionSettings(Amazon.Ads.DSP.DisplayCallToAction.ClickToAppDisplayCallToActionSettings)
        indirect case clickToUrlDisplayCallToActionSettings(Amazon.Ads.DSP.DisplayCallToAction.ClickToUrlDisplayCallToActionSettings)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.DisplayCallToAction {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["clickToAppDisplayCallToActionSettings"]) {
                    return .clickToAppDisplayCallToActionSettings(try Amazon.Ads.DSP.DisplayCallToAction.ClickToAppDisplayCallToActionSettings.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["clickToUrlDisplayCallToActionSettings"]) {
                    return .clickToUrlDisplayCallToActionSettings(try Amazon.Ads.DSP.DisplayCallToAction.ClickToUrlDisplayCallToActionSettings.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickToAppDisplayCallToActionSettings(let value): try Amazon.Ads.DSP.DisplayCallToAction.ClickToAppDisplayCallToActionSettings.coder.json(value)
                case .clickToUrlDisplayCallToActionSettings(let value): try Amazon.Ads.DSP.DisplayCallToAction.ClickToUrlDisplayCallToActionSettings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.DisplayCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToAppDisplayCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickToAppDisplayCallToActionSettings")
        public var clickToAppDisplayCallToActionSettings: Amazon.Ads.DSP.ClickToAppDisplayCallToActionSettings

        public init(clickToAppDisplayCallToActionSettings: Amazon.Ads.DSP.ClickToAppDisplayCallToActionSettings) {
            self.clickToAppDisplayCallToActionSettings = clickToAppDisplayCallToActionSettings
        }
    }
}

extension Amazon.Ads.DSP.DisplayCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToUrlDisplayCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickToUrlDisplayCallToActionSettings")
        public var clickToUrlDisplayCallToActionSettings: Amazon.Ads.DSP.ClickToUrlDisplayCallToActionSettings

        public init(clickToUrlDisplayCallToActionSettings: Amazon.Ads.DSP.ClickToUrlDisplayCallToActionSettings) {
            self.clickToUrlDisplayCallToActionSettings = clickToUrlDisplayCallToActionSettings
        }
    }
}
