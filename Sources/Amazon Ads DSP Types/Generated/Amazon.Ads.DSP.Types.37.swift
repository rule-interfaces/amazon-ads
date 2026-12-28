public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case keywordTarget(Amazon.Ads.DSP.CreateTargetDetails.KeywordTarget)
        indirect case productTarget(Amazon.Ads.DSP.CreateTargetDetails.ProductTarget)
        indirect case productCategoryTarget(Amazon.Ads.DSP.CreateTargetDetails.ProductCategoryTarget)
        indirect case audienceTarget(Amazon.Ads.DSP.CreateTargetDetails.AudienceTarget)
        indirect case locationTarget(Amazon.Ads.DSP.CreateTargetDetails.LocationTarget)
        indirect case domainTarget(Amazon.Ads.DSP.CreateTargetDetails.DomainTarget)
        indirect case appTarget(Amazon.Ads.DSP.CreateTargetDetails.AppTarget)
        indirect case deviceTarget(Amazon.Ads.DSP.CreateTargetDetails.DeviceTarget)
        indirect case dayPartTarget(Amazon.Ads.DSP.CreateTargetDetails.DayPartTarget)
        indirect case contentCategoryTarget(Amazon.Ads.DSP.CreateTargetDetails.ContentCategoryTarget)
        indirect case contentGenreTarget(Amazon.Ads.DSP.CreateTargetDetails.ContentGenreTarget)
        indirect case contentRatingTarget(Amazon.Ads.DSP.CreateTargetDetails.ContentRatingTarget)
        indirect case brandSafetyTierTarget(Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyTierTarget)
        indirect case brandSafetyCategoryTarget(Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyCategoryTarget)
        indirect case inventorySourceTarget(Amazon.Ads.DSP.CreateTargetDetails.InventorySourceTarget)
        indirect case adInitiationTarget(Amazon.Ads.DSP.CreateTargetDetails.AdInitiationTarget)
        indirect case adPlayerSizeTarget(Amazon.Ads.DSP.CreateTargetDetails.AdPlayerSizeTarget)
        indirect case videoAdFormatTarget(Amazon.Ads.DSP.CreateTargetDetails.VideoAdFormatTarget)
        indirect case thirdPartyTarget(Amazon.Ads.DSP.CreateTargetDetails.ThirdPartyTarget)
        indirect case themeTarget(Amazon.Ads.DSP.CreateTargetDetails.ThemeTarget)
        indirect case contentInstreamPositionTarget(Amazon.Ads.DSP.CreateTargetDetails.ContentInstreamPositionTarget)
        indirect case contentOutstreamPositionTarget(Amazon.Ads.DSP.CreateTargetDetails.ContentOutstreamPositionTarget)
        indirect case videoContentDurationTarget(Amazon.Ads.DSP.CreateTargetDetails.VideoContentDurationTarget)
        indirect case foldPositionTarget(Amazon.Ads.DSP.CreateTargetDetails.FoldPositionTarget)
        indirect case nativeContentPositionTarget(Amazon.Ads.DSP.CreateTargetDetails.NativeContentPositionTarget)
        indirect case placementTypeTarget(Amazon.Ads.DSP.CreateTargetDetails.PlacementTypeTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["keywordTarget"]) { return .keywordTarget(try Amazon.Ads.DSP.CreateTargetDetails.KeywordTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["productTarget"]) { return .productTarget(try Amazon.Ads.DSP.CreateTargetDetails.ProductTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["productCategoryTarget"]) {
                    return .productCategoryTarget(try Amazon.Ads.DSP.CreateTargetDetails.ProductCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["audienceTarget"]) { return .audienceTarget(try Amazon.Ads.DSP.CreateTargetDetails.AudienceTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["locationTarget"]) { return .locationTarget(try Amazon.Ads.DSP.CreateTargetDetails.LocationTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainTarget"]) { return .domainTarget(try Amazon.Ads.DSP.CreateTargetDetails.DomainTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["appTarget"]) { return .appTarget(try Amazon.Ads.DSP.CreateTargetDetails.AppTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["deviceTarget"]) { return .deviceTarget(try Amazon.Ads.DSP.CreateTargetDetails.DeviceTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["dayPartTarget"]) { return .dayPartTarget(try Amazon.Ads.DSP.CreateTargetDetails.DayPartTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentCategoryTarget"]) {
                    return .contentCategoryTarget(try Amazon.Ads.DSP.CreateTargetDetails.ContentCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentGenreTarget"]) { return .contentGenreTarget(try Amazon.Ads.DSP.CreateTargetDetails.ContentGenreTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentRatingTarget"]) {
                    return .contentRatingTarget(try Amazon.Ads.DSP.CreateTargetDetails.ContentRatingTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["brandSafetyTierTarget"]) {
                    return .brandSafetyTierTarget(try Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyTierTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["brandSafetyCategoryTarget"]) {
                    return .brandSafetyCategoryTarget(try Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyCategoryTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["inventorySourceTarget"]) {
                    return .inventorySourceTarget(try Amazon.Ads.DSP.CreateTargetDetails.InventorySourceTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["adInitiationTarget"]) { return .adInitiationTarget(try Amazon.Ads.DSP.CreateTargetDetails.AdInitiationTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["adPlayerSizeTarget"]) { return .adPlayerSizeTarget(try Amazon.Ads.DSP.CreateTargetDetails.AdPlayerSizeTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoAdFormatTarget"]) {
                    return .videoAdFormatTarget(try Amazon.Ads.DSP.CreateTargetDetails.VideoAdFormatTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["thirdPartyTarget"]) { return .thirdPartyTarget(try Amazon.Ads.DSP.CreateTargetDetails.ThirdPartyTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["themeTarget"]) { return .themeTarget(try Amazon.Ads.DSP.CreateTargetDetails.ThemeTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentInstreamPositionTarget"]) {
                    return .contentInstreamPositionTarget(try Amazon.Ads.DSP.CreateTargetDetails.ContentInstreamPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["contentOutstreamPositionTarget"]) {
                    return .contentOutstreamPositionTarget(try Amazon.Ads.DSP.CreateTargetDetails.ContentOutstreamPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["videoContentDurationTarget"]) {
                    return .videoContentDurationTarget(try Amazon.Ads.DSP.CreateTargetDetails.VideoContentDurationTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["foldPositionTarget"]) { return .foldPositionTarget(try Amazon.Ads.DSP.CreateTargetDetails.FoldPositionTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["nativeContentPositionTarget"]) {
                    return .nativeContentPositionTarget(try Amazon.Ads.DSP.CreateTargetDetails.NativeContentPositionTarget.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["placementTypeTarget"]) {
                    return .placementTypeTarget(try Amazon.Ads.DSP.CreateTargetDetails.PlacementTypeTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.KeywordTarget.coder.json(value)
                case .productTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ProductTarget.coder.json(value)
                case .productCategoryTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ProductCategoryTarget.coder.json(value)
                case .audienceTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.AudienceTarget.coder.json(value)
                case .locationTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.LocationTarget.coder.json(value)
                case .domainTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.DomainTarget.coder.json(value)
                case .appTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.AppTarget.coder.json(value)
                case .deviceTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.DeviceTarget.coder.json(value)
                case .dayPartTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.DayPartTarget.coder.json(value)
                case .contentCategoryTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ContentCategoryTarget.coder.json(value)
                case .contentGenreTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ContentGenreTarget.coder.json(value)
                case .contentRatingTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ContentRatingTarget.coder.json(value)
                case .brandSafetyTierTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyTierTarget.coder.json(value)
                case .brandSafetyCategoryTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.BrandSafetyCategoryTarget.coder.json(value)
                case .inventorySourceTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.InventorySourceTarget.coder.json(value)
                case .adInitiationTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.AdInitiationTarget.coder.json(value)
                case .adPlayerSizeTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.AdPlayerSizeTarget.coder.json(value)
                case .videoAdFormatTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.VideoAdFormatTarget.coder.json(value)
                case .thirdPartyTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ThirdPartyTarget.coder.json(value)
                case .themeTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ThemeTarget.coder.json(value)
                case .contentInstreamPositionTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ContentInstreamPositionTarget.coder.json(value)
                case .contentOutstreamPositionTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.ContentOutstreamPositionTarget.coder.json(value)
                case .videoContentDurationTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.VideoContentDurationTarget.coder.json(value)
                case .foldPositionTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.FoldPositionTarget.coder.json(value)
                case .nativeContentPositionTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.NativeContentPositionTarget.coder.json(value)
                case .placementTypeTarget(let value): try Amazon.Ads.DSP.CreateTargetDetails.PlacementTypeTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordTarget: Hashable, Sendable, JSON.Coded {
        @Named("keywordTarget")
        public var keywordTarget: Amazon.Ads.DSP.CreateKeywordTarget

        public init(keywordTarget: Amazon.Ads.DSP.CreateKeywordTarget) {
            self.keywordTarget = keywordTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTarget: Hashable, Sendable, JSON.Coded {
        @Named("productTarget")
        public var productTarget: Amazon.Ads.DSP.CreateProductTarget

        public init(productTarget: Amazon.Ads.DSP.CreateProductTarget) {
            self.productTarget = productTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("productCategoryTarget")
        public var productCategoryTarget: Amazon.Ads.DSP.CreateProductCategoryTarget

        public init(productCategoryTarget: Amazon.Ads.DSP.CreateProductCategoryTarget) {
            self.productCategoryTarget = productCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudienceTarget: Hashable, Sendable, JSON.Coded {
        @Named("audienceTarget")
        public var audienceTarget: Amazon.Ads.DSP.CreateAudienceTarget

        public init(audienceTarget: Amazon.Ads.DSP.CreateAudienceTarget) {
            self.audienceTarget = audienceTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationTarget: Hashable, Sendable, JSON.Coded {
        @Named("locationTarget")
        public var locationTarget: Amazon.Ads.DSP.CreateLocationTarget

        public init(locationTarget: Amazon.Ads.DSP.CreateLocationTarget) {
            self.locationTarget = locationTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainTarget")
        public var domainTarget: Amazon.Ads.DSP.CreateDomainTarget

        public init(domainTarget: Amazon.Ads.DSP.CreateDomainTarget) {
            self.domainTarget = domainTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppTarget: Hashable, Sendable, JSON.Coded {
        @Named("appTarget")
        public var appTarget: Amazon.Ads.DSP.CreateAppTarget

        public init(appTarget: Amazon.Ads.DSP.CreateAppTarget) {
            self.appTarget = appTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceTarget: Hashable, Sendable, JSON.Coded {
        @Named("deviceTarget")
        public var deviceTarget: Amazon.Ads.DSP.CreateDeviceTarget

        public init(deviceTarget: Amazon.Ads.DSP.CreateDeviceTarget) {
            self.deviceTarget = deviceTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DayPartTarget: Hashable, Sendable, JSON.Coded {
        @Named("dayPartTarget")
        public var dayPartTarget: Amazon.Ads.DSP.CreateDayPartTarget

        public init(dayPartTarget: Amazon.Ads.DSP.CreateDayPartTarget) {
            self.dayPartTarget = dayPartTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentCategoryTarget")
        public var contentCategoryTarget: Amazon.Ads.DSP.CreateContentCategoryTarget

        public init(contentCategoryTarget: Amazon.Ads.DSP.CreateContentCategoryTarget) {
            self.contentCategoryTarget = contentCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentGenreTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentGenreTarget")
        public var contentGenreTarget: Amazon.Ads.DSP.CreateContentGenreTarget

        public init(contentGenreTarget: Amazon.Ads.DSP.CreateContentGenreTarget) {
            self.contentGenreTarget = contentGenreTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRatingTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentRatingTarget")
        public var contentRatingTarget: Amazon.Ads.DSP.CreateContentRatingTarget

        public init(contentRatingTarget: Amazon.Ads.DSP.CreateContentRatingTarget) {
            self.contentRatingTarget = contentRatingTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSafetyTierTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyTierTarget")
        public var brandSafetyTierTarget: Amazon.Ads.DSP.CreateBrandSafetyTierTarget

        public init(brandSafetyTierTarget: Amazon.Ads.DSP.CreateBrandSafetyTierTarget) {
            self.brandSafetyTierTarget = brandSafetyTierTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSafetyCategoryTarget: Hashable, Sendable, JSON.Coded {
        @Named("brandSafetyCategoryTarget")
        public var brandSafetyCategoryTarget: Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget

        public init(brandSafetyCategoryTarget: Amazon.Ads.DSP.CreateBrandSafetyCategoryTarget) {
            self.brandSafetyCategoryTarget = brandSafetyCategoryTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventorySourceTarget: Hashable, Sendable, JSON.Coded {
        @Named("inventorySourceTarget")
        public var inventorySourceTarget: Amazon.Ads.DSP.CreateInventorySourceTarget

        public init(inventorySourceTarget: Amazon.Ads.DSP.CreateInventorySourceTarget) {
            self.inventorySourceTarget = inventorySourceTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdInitiationTarget: Hashable, Sendable, JSON.Coded {
        @Named("adInitiationTarget")
        public var adInitiationTarget: Amazon.Ads.DSP.CreateAdInitiationTarget

        public init(adInitiationTarget: Amazon.Ads.DSP.CreateAdInitiationTarget) {
            self.adInitiationTarget = adInitiationTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdPlayerSizeTarget: Hashable, Sendable, JSON.Coded {
        @Named("adPlayerSizeTarget")
        public var adPlayerSizeTarget: Amazon.Ads.DSP.CreateAdPlayerSizeTarget

        public init(adPlayerSizeTarget: Amazon.Ads.DSP.CreateAdPlayerSizeTarget) {
            self.adPlayerSizeTarget = adPlayerSizeTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAdFormatTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoAdFormatTarget")
        public var videoAdFormatTarget: Amazon.Ads.DSP.CreateVideoAdFormatTarget

        public init(videoAdFormatTarget: Amazon.Ads.DSP.CreateVideoAdFormatTarget) {
            self.videoAdFormatTarget = videoAdFormatTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyTarget: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyTarget")
        public var thirdPartyTarget: Amazon.Ads.DSP.CreateThirdPartyTarget

        public init(thirdPartyTarget: Amazon.Ads.DSP.CreateThirdPartyTarget) {
            self.thirdPartyTarget = thirdPartyTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeTarget: Hashable, Sendable, JSON.Coded {
        @Named("themeTarget")
        public var themeTarget: Amazon.Ads.DSP.CreateThemeTarget

        public init(themeTarget: Amazon.Ads.DSP.CreateThemeTarget) {
            self.themeTarget = themeTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentInstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentInstreamPositionTarget")
        public var contentInstreamPositionTarget: Amazon.Ads.DSP.CreateContentInstreamPositionTarget

        public init(contentInstreamPositionTarget: Amazon.Ads.DSP.CreateContentInstreamPositionTarget) {
            self.contentInstreamPositionTarget = contentInstreamPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentOutstreamPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("contentOutstreamPositionTarget")
        public var contentOutstreamPositionTarget: Amazon.Ads.DSP.CreateContentOutstreamPositionTarget

        public init(contentOutstreamPositionTarget: Amazon.Ads.DSP.CreateContentOutstreamPositionTarget) {
            self.contentOutstreamPositionTarget = contentOutstreamPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoContentDurationTarget: Hashable, Sendable, JSON.Coded {
        @Named("videoContentDurationTarget")
        public var videoContentDurationTarget: Amazon.Ads.DSP.CreateVideoContentDurationTarget

        public init(videoContentDurationTarget: Amazon.Ads.DSP.CreateVideoContentDurationTarget) {
            self.videoContentDurationTarget = videoContentDurationTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FoldPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("foldPositionTarget")
        public var foldPositionTarget: Amazon.Ads.DSP.CreateFoldPositionTarget

        public init(foldPositionTarget: Amazon.Ads.DSP.CreateFoldPositionTarget) {
            self.foldPositionTarget = foldPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeContentPositionTarget: Hashable, Sendable, JSON.Coded {
        @Named("nativeContentPositionTarget")
        public var nativeContentPositionTarget: Amazon.Ads.DSP.CreateNativeContentPositionTarget

        public init(nativeContentPositionTarget: Amazon.Ads.DSP.CreateNativeContentPositionTarget) {
            self.nativeContentPositionTarget = nativeContentPositionTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementTypeTarget: Hashable, Sendable, JSON.Coded {
        @Named("placementTypeTarget")
        public var placementTypeTarget: Amazon.Ads.DSP.CreatePlacementTypeTarget

        public init(placementTypeTarget: Amazon.Ads.DSP.CreatePlacementTypeTarget) {
            self.placementTypeTarget = placementTypeTarget
        }
    }
}
