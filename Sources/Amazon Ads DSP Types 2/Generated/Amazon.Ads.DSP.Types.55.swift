public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum UpdateDisplayCallToAction: Hashable, Sendable, JSON.Coded {
        indirect case clickToUrlDisplayCallToActionSettings(Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToUrlDisplayCallToActionSettings)
        indirect case clickToAppDisplayCallToActionSettings(Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToAppDisplayCallToActionSettings)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.UpdateDisplayCallToAction {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["clickToUrlDisplayCallToActionSettings"]) {
                    return .clickToUrlDisplayCallToActionSettings(try Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToUrlDisplayCallToActionSettings.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["clickToAppDisplayCallToActionSettings"]) {
                    return .clickToAppDisplayCallToActionSettings(try Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToAppDisplayCallToActionSettings.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickToUrlDisplayCallToActionSettings(let value): try Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToUrlDisplayCallToActionSettings.coder.json(value)
                case .clickToAppDisplayCallToActionSettings(let value): try Amazon.Ads.DSP.UpdateDisplayCallToAction.ClickToAppDisplayCallToActionSettings.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.UpdateDisplayCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToUrlDisplayCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickToUrlDisplayCallToActionSettings")
        public var clickToUrlDisplayCallToActionSettings: Amazon.Ads.DSP.UpdateClickToUrlDisplayCallToActionSettings

        public init(clickToUrlDisplayCallToActionSettings: Amazon.Ads.DSP.UpdateClickToUrlDisplayCallToActionSettings) {
            self.clickToUrlDisplayCallToActionSettings = clickToUrlDisplayCallToActionSettings
        }
    }
}

extension Amazon.Ads.DSP.UpdateDisplayCallToAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickToAppDisplayCallToActionSettings: Hashable, Sendable, JSON.Coded {
        @Named("clickToAppDisplayCallToActionSettings")
        public var clickToAppDisplayCallToActionSettings: Amazon.Ads.DSP.UpdateClickToAppDisplayCallToActionSettings

        public init(clickToAppDisplayCallToActionSettings: Amazon.Ads.DSP.UpdateClickToAppDisplayCallToActionSettings) {
            self.clickToAppDisplayCallToActionSettings = clickToAppDisplayCallToActionSettings
        }
    }
}
