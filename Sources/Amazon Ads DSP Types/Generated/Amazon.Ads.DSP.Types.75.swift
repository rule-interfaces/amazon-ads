public import Amazon_Ads_DSP_Types_1
public import Amazon_Ads_DSP_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum ThirdPartyTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case doubleVerifyAuthenticAttention(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticAttention)
        indirect case doubleVerifyAuthenticBrandSafety(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety)
        indirect case doubleVerifyBrandSafety(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyBrandSafety)
        indirect case doubleVerifyCustomContextualSegmentId(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId)
        indirect case doubleVerifyFraudInvalidTraffic(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic)
        indirect case doubleVerifyStandardDisplayBrandSafety(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety)
        indirect case doubleVerifyViewability(Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyViewability)
        indirect case integralAdScienceBrandSafety(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceBrandSafety)
        indirect case integralAdScienceContextualAvoidance(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance)
        indirect case integralAdScienceContextualTargeting(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualTargeting)
        indirect case integralAdScienceFraudInvalidTraffic(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic)
        indirect case integralAdScienceQualitySync(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceQualitySync)
        indirect case integralAdScienceViewability(Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceViewability)
        indirect case newsGuardBrandGuardMisinformationSafety(Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety)
        indirect case newsGuardBrandGuardTrustedNewsTargeting(Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting)
        indirect case pixalateFraudInvalidTraffic(Amazon.Ads.DSP.ThirdPartyTargetDetails.PixalateFraudInvalidTraffic)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyAuthenticAttention"]) {
                    return .doubleVerifyAuthenticAttention(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticAttention.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyAuthenticBrandSafety"]) {
                    return .doubleVerifyAuthenticBrandSafety(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyBrandSafety"]) {
                    return .doubleVerifyBrandSafety(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyCustomContextualSegmentId"]) {
                    return .doubleVerifyCustomContextualSegmentId(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyFraudInvalidTraffic"]) {
                    return .doubleVerifyFraudInvalidTraffic(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyStandardDisplayBrandSafety"]) {
                    return .doubleVerifyStandardDisplayBrandSafety(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["doubleVerifyViewability"]) {
                    return .doubleVerifyViewability(try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyViewability.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceBrandSafety"]) {
                    return .integralAdScienceBrandSafety(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceBrandSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceContextualAvoidance"]) {
                    return .integralAdScienceContextualAvoidance(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceContextualTargeting"]) {
                    return .integralAdScienceContextualTargeting(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualTargeting.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceFraudInvalidTraffic"]) {
                    return .integralAdScienceFraudInvalidTraffic(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceQualitySync"]) {
                    return .integralAdScienceQualitySync(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceQualitySync.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["integralAdScienceViewability"]) {
                    return .integralAdScienceViewability(try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceViewability.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["newsGuardBrandGuardMisinformationSafety"]) {
                    return .newsGuardBrandGuardMisinformationSafety(try Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["newsGuardBrandGuardTrustedNewsTargeting"]) {
                    return .newsGuardBrandGuardTrustedNewsTargeting(try Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["pixalateFraudInvalidTraffic"]) {
                    return .pixalateFraudInvalidTraffic(try Amazon.Ads.DSP.ThirdPartyTargetDetails.PixalateFraudInvalidTraffic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .doubleVerifyAuthenticAttention(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticAttention.coder.json(value)
                case .doubleVerifyAuthenticBrandSafety(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyAuthenticBrandSafety.coder.json(value)
                case .doubleVerifyBrandSafety(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyBrandSafety.coder.json(value)
                case .doubleVerifyCustomContextualSegmentId(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyCustomContextualSegmentId.coder.json(value)
                case .doubleVerifyFraudInvalidTraffic(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyFraudInvalidTraffic.coder.json(value)
                case .doubleVerifyStandardDisplayBrandSafety(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyStandardDisplayBrandSafety.coder.json(value)
                case .doubleVerifyViewability(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.DoubleVerifyViewability.coder.json(value)
                case .integralAdScienceBrandSafety(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceBrandSafety.coder.json(value)
                case .integralAdScienceContextualAvoidance(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualAvoidance.coder.json(value)
                case .integralAdScienceContextualTargeting(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceContextualTargeting.coder.json(value)
                case .integralAdScienceFraudInvalidTraffic(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceFraudInvalidTraffic.coder.json(value)
                case .integralAdScienceQualitySync(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceQualitySync.coder.json(value)
                case .integralAdScienceViewability(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.IntegralAdScienceViewability.coder.json(value)
                case .newsGuardBrandGuardMisinformationSafety(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardMisinformationSafety.coder.json(value)
                case .newsGuardBrandGuardTrustedNewsTargeting(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.NewsGuardBrandGuardTrustedNewsTargeting.coder.json(value)
                case .pixalateFraudInvalidTraffic(let value): try Amazon.Ads.DSP.ThirdPartyTargetDetails.PixalateFraudInvalidTraffic.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyAuthenticAttention: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyAuthenticAttention")
        public var doubleVerifyAuthenticAttention: Amazon.Ads.DSP.DoubleVerifyAuthenticAttention

        public init(doubleVerifyAuthenticAttention: Amazon.Ads.DSP.DoubleVerifyAuthenticAttention) {
            self.doubleVerifyAuthenticAttention = doubleVerifyAuthenticAttention
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyAuthenticBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyAuthenticBrandSafety")
        public var doubleVerifyAuthenticBrandSafety: Amazon.Ads.DSP.DoubleVerifyAuthenticBrandSafety

        public init(doubleVerifyAuthenticBrandSafety: Amazon.Ads.DSP.DoubleVerifyAuthenticBrandSafety) {
            self.doubleVerifyAuthenticBrandSafety = doubleVerifyAuthenticBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyBrandSafety")
        public var doubleVerifyBrandSafety: Amazon.Ads.DSP.DoubleVerifyBrandSafety

        public init(doubleVerifyBrandSafety: Amazon.Ads.DSP.DoubleVerifyBrandSafety) {
            self.doubleVerifyBrandSafety = doubleVerifyBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyCustomContextualSegmentId: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyCustomContextualSegmentId")
        public var doubleVerifyCustomContextualSegmentId: Amazon.Ads.DSP.DoubleVerifyCustomContextualSegmentId

        public init(doubleVerifyCustomContextualSegmentId: Amazon.Ads.DSP.DoubleVerifyCustomContextualSegmentId) {
            self.doubleVerifyCustomContextualSegmentId = doubleVerifyCustomContextualSegmentId
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyFraudInvalidTraffic")
        public var doubleVerifyFraudInvalidTraffic: Amazon.Ads.DSP.DoubleVerifyFraudInvalidTraffic

        public init(doubleVerifyFraudInvalidTraffic: Amazon.Ads.DSP.DoubleVerifyFraudInvalidTraffic) {
            self.doubleVerifyFraudInvalidTraffic = doubleVerifyFraudInvalidTraffic
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyStandardDisplayBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyStandardDisplayBrandSafety")
        public var doubleVerifyStandardDisplayBrandSafety: Amazon.Ads.DSP.DoubleVerifyStandardDisplayBrandSafety

        public init(doubleVerifyStandardDisplayBrandSafety: Amazon.Ads.DSP.DoubleVerifyStandardDisplayBrandSafety) {
            self.doubleVerifyStandardDisplayBrandSafety = doubleVerifyStandardDisplayBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleVerifyViewability: Hashable, Sendable, JSON.Coded {
        @Named("doubleVerifyViewability")
        public var doubleVerifyViewability: Amazon.Ads.DSP.DoubleVerifyViewability

        public init(doubleVerifyViewability: Amazon.Ads.DSP.DoubleVerifyViewability) {
            self.doubleVerifyViewability = doubleVerifyViewability
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceBrandSafety: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceBrandSafety")
        public var integralAdScienceBrandSafety: Amazon.Ads.DSP.IntegralAdScienceBrandSafety

        public init(integralAdScienceBrandSafety: Amazon.Ads.DSP.IntegralAdScienceBrandSafety) {
            self.integralAdScienceBrandSafety = integralAdScienceBrandSafety
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceContextualAvoidance: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceContextualAvoidance")
        public var integralAdScienceContextualAvoidance: Amazon.Ads.DSP.IntegralAdScienceContextualAvoidance

        public init(integralAdScienceContextualAvoidance: Amazon.Ads.DSP.IntegralAdScienceContextualAvoidance) {
            self.integralAdScienceContextualAvoidance = integralAdScienceContextualAvoidance
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceContextualTargeting: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceContextualTargeting")
        public var integralAdScienceContextualTargeting: Amazon.Ads.DSP.IntegralAdScienceContextualTargeting

        public init(integralAdScienceContextualTargeting: Amazon.Ads.DSP.IntegralAdScienceContextualTargeting) {
            self.integralAdScienceContextualTargeting = integralAdScienceContextualTargeting
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceFraudInvalidTraffic")
        public var integralAdScienceFraudInvalidTraffic: Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic

        public init(integralAdScienceFraudInvalidTraffic: Amazon.Ads.DSP.IntegralAdScienceFraudInvalidTraffic) {
            self.integralAdScienceFraudInvalidTraffic = integralAdScienceFraudInvalidTraffic
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceQualitySync: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceQualitySync")
        public var integralAdScienceQualitySync: Amazon.Ads.DSP.IntegralAdScienceQualitySync

        public init(integralAdScienceQualitySync: Amazon.Ads.DSP.IntegralAdScienceQualitySync) {
            self.integralAdScienceQualitySync = integralAdScienceQualitySync
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegralAdScienceViewability: Hashable, Sendable, JSON.Coded {
        @Named("integralAdScienceViewability")
        public var integralAdScienceViewability: Amazon.Ads.DSP.IntegralAdScienceViewability

        public init(integralAdScienceViewability: Amazon.Ads.DSP.IntegralAdScienceViewability) {
            self.integralAdScienceViewability = integralAdScienceViewability
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsGuardBrandGuardMisinformationSafety: Hashable, Sendable, JSON.Coded {
        @Named("newsGuardBrandGuardMisinformationSafety")
        public var newsGuardBrandGuardMisinformationSafety: Amazon.Ads.DSP.NewsGuardBrandGuardMisinformationSafety

        public init(newsGuardBrandGuardMisinformationSafety: Amazon.Ads.DSP.NewsGuardBrandGuardMisinformationSafety) {
            self.newsGuardBrandGuardMisinformationSafety = newsGuardBrandGuardMisinformationSafety
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsGuardBrandGuardTrustedNewsTargeting: Hashable, Sendable, JSON.Coded {
        @Named("newsGuardBrandGuardTrustedNewsTargeting")
        public var newsGuardBrandGuardTrustedNewsTargeting: Amazon.Ads.DSP.NewsGuardBrandGuardTrustedNewsTargeting

        public init(newsGuardBrandGuardTrustedNewsTargeting: Amazon.Ads.DSP.NewsGuardBrandGuardTrustedNewsTargeting) {
            self.newsGuardBrandGuardTrustedNewsTargeting = newsGuardBrandGuardTrustedNewsTargeting
        }
    }
}

extension Amazon.Ads.DSP.ThirdPartyTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixalateFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("pixalateFraudInvalidTraffic")
        public var pixalateFraudInvalidTraffic: Amazon.Ads.DSP.PixalateFraudInvalidTraffic

        public init(pixalateFraudInvalidTraffic: Amazon.Ads.DSP.PixalateFraudInvalidTraffic) {
            self.pixalateFraudInvalidTraffic = pixalateFraudInvalidTraffic
        }
    }
}
