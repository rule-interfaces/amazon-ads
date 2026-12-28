public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateThirdPartyTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case doubleVerifyFraudInvalidTraffic(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic)
        indirect case doubleVerifyStandardDisplayBrandSafety(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety)
        indirect case doubleVerifyBrandSafety(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyBrandSafety)
        indirect case doubleVerifyViewability(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyViewability)
        indirect case doubleVerifyAuthenticBrandSafety(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety)
        indirect case doubleVerifyCustomContextualSegmentId(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId)
        indirect case doubleVerifyAuthenticAttention(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticAttention)
        indirect case integralAdScienceFraudInvalidTraffic(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic)
        indirect case integralAdScienceBrandSafety(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceBrandSafety)
        indirect case integralAdScienceViewability(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceViewability)
        indirect case integralAdScienceContextualTargeting(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualTargeting)
        indirect case integralAdScienceContextualAvoidance(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance)
        indirect case pixalateFraudInvalidTraffic(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.PixalateFraudInvalidTraffic)
        indirect case integralAdScienceQualitySync(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceQualitySync)
        indirect case newsGuardBrandGuardTrustedNewsTargeting(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting)
        indirect case newsGuardBrandGuardMisinformationSafety(Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyFraudInvalidTraffic"]) {
                    return .doubleVerifyFraudInvalidTraffic(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyStandardDisplayBrandSafety"]) {
                    return .doubleVerifyStandardDisplayBrandSafety(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyBrandSafety"]) {
                    return .doubleVerifyBrandSafety(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyViewability"]) {
                    return .doubleVerifyViewability(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyViewability.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyAuthenticBrandSafety"]) {
                    return .doubleVerifyAuthenticBrandSafety(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyCustomContextualSegmentId"]) {
                    return .doubleVerifyCustomContextualSegmentId(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyAuthenticAttention"]) {
                    return .doubleVerifyAuthenticAttention(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticAttention.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceFraudInvalidTraffic"]) {
                    return .integralAdScienceFraudInvalidTraffic(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceBrandSafety"]) {
                    return .integralAdScienceBrandSafety(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceViewability"]) {
                    return .integralAdScienceViewability(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceViewability.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceContextualTargeting"]) {
                    return .integralAdScienceContextualTargeting(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualTargeting.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceContextualAvoidance"]) {
                    return .integralAdScienceContextualAvoidance(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["pixalateFraudInvalidTraffic"]) {
                    return .pixalateFraudInvalidTraffic(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.PixalateFraudInvalidTraffic.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceQualitySync"]) {
                    return .integralAdScienceQualitySync(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceQualitySync.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["newsGuardBrandGuardTrustedNewsTargeting"]) {
                    return .newsGuardBrandGuardTrustedNewsTargeting(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["newsGuardBrandGuardMisinformationSafety"]) {
                    return .newsGuardBrandGuardMisinformationSafety(try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .doubleVerifyFraudInvalidTraffic(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic.coder.json(value)
                case .doubleVerifyStandardDisplayBrandSafety(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety.coder.json(value)
                case .doubleVerifyBrandSafety(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyBrandSafety.coder.json(value)
                case .doubleVerifyViewability(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyViewability.coder.json(value)
                case .doubleVerifyAuthenticBrandSafety(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety.coder.json(value)
                case .doubleVerifyCustomContextualSegmentId(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId.coder.json(value)
                case .doubleVerifyAuthenticAttention(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.DoubleVerifyAuthenticAttention.coder.json(value)
                case .integralAdScienceFraudInvalidTraffic(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic.coder.json(value)
                case .integralAdScienceBrandSafety(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceBrandSafety.coder.json(value)
                case .integralAdScienceViewability(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceViewability.coder.json(value)
                case .integralAdScienceContextualTargeting(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualTargeting.coder.json(value)
                case .integralAdScienceContextualAvoidance(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance.coder.json(value)
                case .pixalateFraudInvalidTraffic(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.PixalateFraudInvalidTraffic.coder.json(value)
                case .integralAdScienceQualitySync(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.IntegralAdScienceQualitySync.coder.json(value)
                case .newsGuardBrandGuardTrustedNewsTargeting(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting.coder.json(value)
                case .newsGuardBrandGuardMisinformationSafety(let value): try Amazon.Ads.DSP.CreateThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyFraudInvalidTraffic")
        public var doubleVerifyFraudInvalidTraffic: Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic

        public init(doubleVerifyFraudInvalidTraffic: Amazon.Ads.DSP.CreateDoubleVerifyFraudInvalidTraffic) {
            self.doubleVerifyFraudInvalidTraffic = doubleVerifyFraudInvalidTraffic
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyStandardDisplayBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyStandardDisplayBrandSafety")
        public var doubleVerifyStandardDisplayBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety

        public init(doubleVerifyStandardDisplayBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyStandardDisplayBrandSafety) {
            self.doubleVerifyStandardDisplayBrandSafety = doubleVerifyStandardDisplayBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyBrandSafety")
        public var doubleVerifyBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety

        public init(doubleVerifyBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyBrandSafety) {
            self.doubleVerifyBrandSafety = doubleVerifyBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyViewability: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyViewability")
        public var doubleVerifyViewability: Amazon.Ads.DSP.CreateDoubleVerifyViewability

        public init(doubleVerifyViewability: Amazon.Ads.DSP.CreateDoubleVerifyViewability) {
            self.doubleVerifyViewability = doubleVerifyViewability
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyAuthenticBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyAuthenticBrandSafety")
        public var doubleVerifyAuthenticBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyAuthenticBrandSafety

        public init(doubleVerifyAuthenticBrandSafety: Amazon.Ads.DSP.CreateDoubleVerifyAuthenticBrandSafety) {
            self.doubleVerifyAuthenticBrandSafety = doubleVerifyAuthenticBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyCustomContextualSegmentId: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyCustomContextualSegmentId")
        public var doubleVerifyCustomContextualSegmentId: Amazon.Ads.DSP.CreateDoubleVerifyCustomContextualSegmentId

        public init(doubleVerifyCustomContextualSegmentId: Amazon.Ads.DSP.CreateDoubleVerifyCustomContextualSegmentId) {
            self.doubleVerifyCustomContextualSegmentId = doubleVerifyCustomContextualSegmentId
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyAuthenticAttention: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyAuthenticAttention")
        public var doubleVerifyAuthenticAttention: Amazon.Ads.DSP.CreateDoubleVerifyAuthenticAttention

        public init(doubleVerifyAuthenticAttention: Amazon.Ads.DSP.CreateDoubleVerifyAuthenticAttention) {
            self.doubleVerifyAuthenticAttention = doubleVerifyAuthenticAttention
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceFraudInvalidTraffic")
        public var integralAdScienceFraudInvalidTraffic: Amazon.Ads.DSP.CreateIntegralAdScienceFraudInvalidTraffic

        public init(integralAdScienceFraudInvalidTraffic: Amazon.Ads.DSP.CreateIntegralAdScienceFraudInvalidTraffic) {
            self.integralAdScienceFraudInvalidTraffic = integralAdScienceFraudInvalidTraffic
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceBrandSafety")
        public var integralAdScienceBrandSafety: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety

        public init(integralAdScienceBrandSafety: Amazon.Ads.DSP.CreateIntegralAdScienceBrandSafety) {
            self.integralAdScienceBrandSafety = integralAdScienceBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceViewability: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceViewability")
        public var integralAdScienceViewability: Amazon.Ads.DSP.CreateIntegralAdScienceViewability

        public init(integralAdScienceViewability: Amazon.Ads.DSP.CreateIntegralAdScienceViewability) {
            self.integralAdScienceViewability = integralAdScienceViewability
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceContextualTargeting: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceContextualTargeting")
        public var integralAdScienceContextualTargeting: Amazon.Ads.DSP.CreateIntegralAdScienceContextualTargeting

        public init(integralAdScienceContextualTargeting: Amazon.Ads.DSP.CreateIntegralAdScienceContextualTargeting) {
            self.integralAdScienceContextualTargeting = integralAdScienceContextualTargeting
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceContextualAvoidance: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceContextualAvoidance")
        public var integralAdScienceContextualAvoidance: Amazon.Ads.DSP.CreateIntegralAdScienceContextualAvoidance

        public init(integralAdScienceContextualAvoidance: Amazon.Ads.DSP.CreateIntegralAdScienceContextualAvoidance) {
            self.integralAdScienceContextualAvoidance = integralAdScienceContextualAvoidance
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixalateFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("pixalateFraudInvalidTraffic")
        public var pixalateFraudInvalidTraffic: Amazon.Ads.DSP.CreatePixalateFraudInvalidTraffic

        public init(pixalateFraudInvalidTraffic: Amazon.Ads.DSP.CreatePixalateFraudInvalidTraffic) {
            self.pixalateFraudInvalidTraffic = pixalateFraudInvalidTraffic
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceQualitySync: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceQualitySync")
        public var integralAdScienceQualitySync: Amazon.Ads.DSP.CreateIntegralAdScienceQualitySync

        public init(integralAdScienceQualitySync: Amazon.Ads.DSP.CreateIntegralAdScienceQualitySync) {
            self.integralAdScienceQualitySync = integralAdScienceQualitySync
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsGuardBrandGuardTrustedNewsTargeting: Hashable, Sendable, JSON.Coded {
        @Named("newsGuardBrandGuardTrustedNewsTargeting")
        public var newsGuardBrandGuardTrustedNewsTargeting: Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting

        public init(newsGuardBrandGuardTrustedNewsTargeting: Amazon.Ads.DSP.CreateNewsGuardBrandGuardTrustedNewsTargeting) {
            self.newsGuardBrandGuardTrustedNewsTargeting = newsGuardBrandGuardTrustedNewsTargeting
        }
    }
}

extension Amazon.Ads.DSP.CreateThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsGuardBrandGuardMisinformationSafety: Hashable, Sendable, JSON.Coded {
        @Named("newsGuardBrandGuardMisinformationSafety")
        public var newsGuardBrandGuardMisinformationSafety: Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety

        public init(newsGuardBrandGuardMisinformationSafety: Amazon.Ads.DSP.CreateNewsGuardBrandGuardMisinformationSafety) {
            self.newsGuardBrandGuardMisinformationSafety = newsGuardBrandGuardMisinformationSafety
        }
    }
}
