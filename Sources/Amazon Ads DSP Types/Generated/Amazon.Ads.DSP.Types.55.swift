public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum TargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case adInitiationTarget(Amazon.Ads.DSP.TargetDetails.AdInitiationTarget)
        indirect case adPlayerSizeTarget(Amazon.Ads.DSP.TargetDetails.AdPlayerSizeTarget)
        indirect case appTarget(Amazon.Ads.DSP.TargetDetails.AppTarget)
        indirect case audienceTarget(Amazon.Ads.DSP.TargetDetails.AudienceTarget)
        indirect case brandSafetyCategoryTarget(Amazon.Ads.DSP.TargetDetails.BrandSafetyCategoryTarget)
        indirect case brandSafetyTierTarget(Amazon.Ads.DSP.TargetDetails.BrandSafetyTierTarget)
        indirect case contentCategoryTarget(Amazon.Ads.DSP.TargetDetails.ContentCategoryTarget)
        indirect case contentGenreTarget(Amazon.Ads.DSP.TargetDetails.ContentGenreTarget)
        indirect case contentInstreamPositionTarget(Amazon.Ads.DSP.TargetDetails.ContentInstreamPositionTarget)
        indirect case contentOutstreamPositionTarget(Amazon.Ads.DSP.TargetDetails.ContentOutstreamPositionTarget)
        indirect case contentRatingTarget(Amazon.Ads.DSP.TargetDetails.ContentRatingTarget)
        indirect case dayPartTarget(Amazon.Ads.DSP.TargetDetails.DayPartTarget)
        indirect case deviceTarget(Amazon.Ads.DSP.TargetDetails.DeviceTarget)
        indirect case domainTarget(Amazon.Ads.DSP.TargetDetails.DomainTarget)
        indirect case foldPositionTarget(Amazon.Ads.DSP.TargetDetails.FoldPositionTarget)
        indirect case inventorySourceTarget(Amazon.Ads.DSP.TargetDetails.InventorySourceTarget)
        indirect case keywordTarget(Amazon.Ads.DSP.TargetDetails.KeywordTarget)
        indirect case locationTarget(Amazon.Ads.DSP.TargetDetails.LocationTarget)
        indirect case nativeContentPositionTarget(Amazon.Ads.DSP.TargetDetails.NativeContentPositionTarget)
        indirect case placementTypeTarget(Amazon.Ads.DSP.TargetDetails.PlacementTypeTarget)
        indirect case productCategoryTarget(Amazon.Ads.DSP.TargetDetails.ProductCategoryTarget)
        indirect case productTarget(Amazon.Ads.DSP.TargetDetails.ProductTarget)
        indirect case themeTarget(Amazon.Ads.DSP.TargetDetails.ThemeTarget)
        indirect case thirdPartyTarget(Amazon.Ads.DSP.TargetDetails.ThirdPartyTarget)
        indirect case videoAdFormatTarget(Amazon.Ads.DSP.TargetDetails.VideoAdFormatTarget)
        indirect case videoContentDurationTarget(Amazon.Ads.DSP.TargetDetails.VideoContentDurationTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["adInitiationTarget"]) { return .adInitiationTarget(try Amazon.Ads.DSP.TargetDetails.AdInitiationTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["adPlayerSizeTarget"]) { return .adPlayerSizeTarget(try Amazon.Ads.DSP.TargetDetails.AdPlayerSizeTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["appTarget"]) { return .appTarget(try Amazon.Ads.DSP.TargetDetails.AppTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["audienceTarget"]) { return .audienceTarget(try Amazon.Ads.DSP.TargetDetails.AudienceTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["brandSafetyCategoryTarget"]) {
                    return .brandSafetyCategoryTarget(try Amazon.Ads.DSP.TargetDetails.BrandSafetyCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["brandSafetyTierTarget"]) {
                    return .brandSafetyTierTarget(try Amazon.Ads.DSP.TargetDetails.BrandSafetyTierTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentCategoryTarget"]) {
                    return .contentCategoryTarget(try Amazon.Ads.DSP.TargetDetails.ContentCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentGenreTarget"]) { return .contentGenreTarget(try Amazon.Ads.DSP.TargetDetails.ContentGenreTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentInstreamPositionTarget"]) {
                    return .contentInstreamPositionTarget(try Amazon.Ads.DSP.TargetDetails.ContentInstreamPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentOutstreamPositionTarget"]) {
                    return .contentOutstreamPositionTarget(try Amazon.Ads.DSP.TargetDetails.ContentOutstreamPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentRatingTarget"]) { return .contentRatingTarget(try Amazon.Ads.DSP.TargetDetails.ContentRatingTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["dayPartTarget"]) { return .dayPartTarget(try Amazon.Ads.DSP.TargetDetails.DayPartTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["deviceTarget"]) { return .deviceTarget(try Amazon.Ads.DSP.TargetDetails.DeviceTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainTarget"]) { return .domainTarget(try Amazon.Ads.DSP.TargetDetails.DomainTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["foldPositionTarget"]) { return .foldPositionTarget(try Amazon.Ads.DSP.TargetDetails.FoldPositionTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["inventorySourceTarget"]) {
                    return .inventorySourceTarget(try Amazon.Ads.DSP.TargetDetails.InventorySourceTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["keywordTarget"]) { return .keywordTarget(try Amazon.Ads.DSP.TargetDetails.KeywordTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["locationTarget"]) { return .locationTarget(try Amazon.Ads.DSP.TargetDetails.LocationTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["nativeContentPositionTarget"]) {
                    return .nativeContentPositionTarget(try Amazon.Ads.DSP.TargetDetails.NativeContentPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["placementTypeTarget"]) { return .placementTypeTarget(try Amazon.Ads.DSP.TargetDetails.PlacementTypeTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.DSP.TargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["productTarget"]) { return .productTarget(try Amazon.Ads.DSP.TargetDetails.ProductTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["themeTarget"]) { return .themeTarget(try Amazon.Ads.DSP.TargetDetails.ThemeTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["thirdPartyTarget"]) { return .thirdPartyTarget(try Amazon.Ads.DSP.TargetDetails.ThirdPartyTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoAdFormatTarget"]) { return .videoAdFormatTarget(try Amazon.Ads.DSP.TargetDetails.VideoAdFormatTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoContentDurationTarget"]) {
                    return .videoContentDurationTarget(try Amazon.Ads.DSP.TargetDetails.VideoContentDurationTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adInitiationTarget(let value): try Amazon.Ads.DSP.TargetDetails.AdInitiationTarget.coder.json(value)
                case .adPlayerSizeTarget(let value): try Amazon.Ads.DSP.TargetDetails.AdPlayerSizeTarget.coder.json(value)
                case .appTarget(let value): try Amazon.Ads.DSP.TargetDetails.AppTarget.coder.json(value)
                case .audienceTarget(let value): try Amazon.Ads.DSP.TargetDetails.AudienceTarget.coder.json(value)
                case .brandSafetyCategoryTarget(let value): try Amazon.Ads.DSP.TargetDetails.BrandSafetyCategoryTarget.coder.json(value)
                case .brandSafetyTierTarget(let value): try Amazon.Ads.DSP.TargetDetails.BrandSafetyTierTarget.coder.json(value)
                case .contentCategoryTarget(let value): try Amazon.Ads.DSP.TargetDetails.ContentCategoryTarget.coder.json(value)
                case .contentGenreTarget(let value): try Amazon.Ads.DSP.TargetDetails.ContentGenreTarget.coder.json(value)
                case .contentInstreamPositionTarget(let value): try Amazon.Ads.DSP.TargetDetails.ContentInstreamPositionTarget.coder.json(value)
                case .contentOutstreamPositionTarget(let value): try Amazon.Ads.DSP.TargetDetails.ContentOutstreamPositionTarget.coder.json(value)
                case .contentRatingTarget(let value): try Amazon.Ads.DSP.TargetDetails.ContentRatingTarget.coder.json(value)
                case .dayPartTarget(let value): try Amazon.Ads.DSP.TargetDetails.DayPartTarget.coder.json(value)
                case .deviceTarget(let value): try Amazon.Ads.DSP.TargetDetails.DeviceTarget.coder.json(value)
                case .domainTarget(let value): try Amazon.Ads.DSP.TargetDetails.DomainTarget.coder.json(value)
                case .foldPositionTarget(let value): try Amazon.Ads.DSP.TargetDetails.FoldPositionTarget.coder.json(value)
                case .inventorySourceTarget(let value): try Amazon.Ads.DSP.TargetDetails.InventorySourceTarget.coder.json(value)
                case .keywordTarget(let value): try Amazon.Ads.DSP.TargetDetails.KeywordTarget.coder.json(value)
                case .locationTarget(let value): try Amazon.Ads.DSP.TargetDetails.LocationTarget.coder.json(value)
                case .nativeContentPositionTarget(let value): try Amazon.Ads.DSP.TargetDetails.NativeContentPositionTarget.coder.json(value)
                case .placementTypeTarget(let value): try Amazon.Ads.DSP.TargetDetails.PlacementTypeTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.DSP.TargetDetails.ProductCategoryTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.DSP.TargetDetails.ProductTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.DSP.TargetDetails.ThemeTarget.coder.json(value)
                case .thirdPartyTarget(let value): try Amazon.Ads.DSP.TargetDetails.ThirdPartyTarget.coder.json(value)
                case .videoAdFormatTarget(let value): try Amazon.Ads.DSP.TargetDetails.VideoAdFormatTarget.coder.json(value)
                case .videoContentDurationTarget(let value): try Amazon.Ads.DSP.TargetDetails.VideoContentDurationTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdInitiationTarget: Hashable, Sendable, JSON.Coded {
        @Named("adInitiationTarget")
        public var adInitiationTarget: Amazon.Ads.DSP.AdInitiationTarget

        public init(adInitiationTarget: Amazon.Ads.DSP.AdInitiationTarget) {
            self.adInitiationTarget = adInitiationTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdPlayerSizeTarget: Hashable, Sendable, JSON.Coded {
        @Named("adPlayerSizeTarget")
        public var adPlayerSizeTarget: Amazon.Ads.DSP.AdPlayerSizeTarget

        public init(adPlayerSizeTarget: Amazon.Ads.DSP.AdPlayerSizeTarget) {
            self.adPlayerSizeTarget = adPlayerSizeTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppTarget: Hashable, Sendable, JSON.Coded {
        @Named("appTarget")
        public var appTarget: Amazon.Ads.DSP.AppTarget

        public init(appTarget: Amazon.Ads.DSP.AppTarget) {
            self.appTarget = appTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudienceTarget: Hashable, Sendable, JSON.Coded {
        @Named("audienceTarget")
        public var audienceTarget: Amazon.Ads.DSP.AudienceTarget

        public init(audienceTarget: Amazon.Ads.DSP.AudienceTarget) {
            self.audienceTarget = audienceTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSafetyCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyCategoryTarget")
        public var brandSafetyCategoryTarget: Amazon.Ads.DSP.BrandSafetyCategoryTarget

        public init(brandSafetyCategoryTarget: Amazon.Ads.DSP.BrandSafetyCategoryTarget) {
            self.brandSafetyCategoryTarget = brandSafetyCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSafetyTierTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyTierTarget")
        public var brandSafetyTierTarget: Amazon.Ads.DSP.BrandSafetyTierTarget

        public init(brandSafetyTierTarget: Amazon.Ads.DSP.BrandSafetyTierTarget) {
            self.brandSafetyTierTarget = brandSafetyTierTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentCategoryTarget")
        public var contentCategoryTarget: Amazon.Ads.DSP.ContentCategoryTarget

        public init(contentCategoryTarget: Amazon.Ads.DSP.ContentCategoryTarget) {
            self.contentCategoryTarget = contentCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentGenreTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentGenreTarget")
        public var contentGenreTarget: Amazon.Ads.DSP.ContentGenreTarget

        public init(contentGenreTarget: Amazon.Ads.DSP.ContentGenreTarget) {
            self.contentGenreTarget = contentGenreTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentInstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentInstreamPositionTarget")
        public var contentInstreamPositionTarget: Amazon.Ads.DSP.ContentInstreamPositionTarget

        public init(contentInstreamPositionTarget: Amazon.Ads.DSP.ContentInstreamPositionTarget) {
            self.contentInstreamPositionTarget = contentInstreamPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentOutstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentOutstreamPositionTarget")
        public var contentOutstreamPositionTarget: Amazon.Ads.DSP.ContentOutstreamPositionTarget

        public init(contentOutstreamPositionTarget: Amazon.Ads.DSP.ContentOutstreamPositionTarget) {
            self.contentOutstreamPositionTarget = contentOutstreamPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRatingTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentRatingTarget")
        public var contentRatingTarget: Amazon.Ads.DSP.ContentRatingTarget

        public init(contentRatingTarget: Amazon.Ads.DSP.ContentRatingTarget) {
            self.contentRatingTarget = contentRatingTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayPartTarget: Hashable, Sendable, JSON.Coded {
        @Named("dayPartTarget")
        public var dayPartTarget: Amazon.Ads.DSP.DayPartTarget

        public init(dayPartTarget: Amazon.Ads.DSP.DayPartTarget) {
            self.dayPartTarget = dayPartTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceTarget: Hashable, Sendable, JSON.Coded {
        @Named("deviceTarget")
        public var deviceTarget: Amazon.Ads.DSP.DeviceTarget

        public init(deviceTarget: Amazon.Ads.DSP.DeviceTarget) {
            self.deviceTarget = deviceTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainTarget")
        public var domainTarget: Amazon.Ads.DSP.DomainTarget

        public init(domainTarget: Amazon.Ads.DSP.DomainTarget) {
            self.domainTarget = domainTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoldPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("foldPositionTarget")
        public var foldPositionTarget: Amazon.Ads.DSP.FoldPositionTarget

        public init(foldPositionTarget: Amazon.Ads.DSP.FoldPositionTarget) {
            self.foldPositionTarget = foldPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventorySourceTarget: Hashable, Sendable, JSON.Coded {
        @Named("inventorySourceTarget")
        public var inventorySourceTarget: Amazon.Ads.DSP.InventorySourceTarget

        public init(inventorySourceTarget: Amazon.Ads.DSP.InventorySourceTarget) {
            self.inventorySourceTarget = inventorySourceTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.DSP.KeywordTarget

        public init(keywordTarget: Amazon.Ads.DSP.KeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationTarget: Hashable, Sendable, JSON.Coded {
        @Named("locationTarget")
        public var locationTarget: Amazon.Ads.DSP.LocationTarget

        public init(locationTarget: Amazon.Ads.DSP.LocationTarget) {
            self.locationTarget = locationTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeContentPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("nativeContentPositionTarget")
        public var nativeContentPositionTarget: Amazon.Ads.DSP.NativeContentPositionTarget

        public init(nativeContentPositionTarget: Amazon.Ads.DSP.NativeContentPositionTarget) {
            self.nativeContentPositionTarget = nativeContentPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementTypeTarget: Hashable, Sendable, JSON.Coded {
        @Named("placementTypeTarget")
        public var placementTypeTarget: Amazon.Ads.DSP.PlacementTypeTarget

        public init(placementTypeTarget: Amazon.Ads.DSP.PlacementTypeTarget) {
            self.placementTypeTarget = placementTypeTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.DSP.ProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.DSP.ProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.DSP.ProductTarget

        public init(productTarget: Amazon.Ads.DSP.ProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.DSP.ThemeTarget

        public init(themeTarget: Amazon.Ads.DSP.ThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyTarget: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyTarget")
        public var thirdPartyTarget: Amazon.Ads.DSP.ThirdPartyTarget

        public init(thirdPartyTarget: Amazon.Ads.DSP.ThirdPartyTarget) {
            self.thirdPartyTarget = thirdPartyTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAdFormatTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoAdFormatTarget")
        public var videoAdFormatTarget: Amazon.Ads.DSP.VideoAdFormatTarget

        public init(videoAdFormatTarget: Amazon.Ads.DSP.VideoAdFormatTarget) {
            self.videoAdFormatTarget = videoAdFormatTarget
        }
    }
}

extension Amazon.Ads.DSP.TargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoContentDurationTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoContentDurationTarget")
        public var videoContentDurationTarget: Amazon.Ads.DSP.VideoContentDurationTarget

        public init(videoContentDurationTarget: Amazon.Ads.DSP.VideoContentDurationTarget) {
            self.videoContentDurationTarget = videoContentDurationTarget
        }
    }
}
