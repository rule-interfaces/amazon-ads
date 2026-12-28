public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum DomainTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case advertiserDomainList(Amazon.Ads.DSP.DomainTargetDetails.AdvertiserDomainList)
        indirect case domainFileTarget(Amazon.Ads.DSP.DomainTargetDetails.DomainFileTarget)
        indirect case domainListTarget(Amazon.Ads.DSP.DomainTargetDetails.DomainListTarget)
        indirect case domainNameTarget(Amazon.Ads.DSP.DomainTargetDetails.DomainNameTarget)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.DomainTargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["advertiserDomainList"]) {
                    return .advertiserDomainList(try Amazon.Ads.DSP.DomainTargetDetails.AdvertiserDomainList.coder.parse(json: json))
                }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainFileTarget"]) { return .domainFileTarget(try Amazon.Ads.DSP.DomainTargetDetails.DomainFileTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainListTarget"]) { return .domainListTarget(try Amazon.Ads.DSP.DomainTargetDetails.DomainListTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainNameTarget"]) { return .domainNameTarget(try Amazon.Ads.DSP.DomainTargetDetails.DomainNameTarget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .advertiserDomainList(let value): try Amazon.Ads.DSP.DomainTargetDetails.AdvertiserDomainList.coder.json(value)
                case .domainFileTarget(let value): try Amazon.Ads.DSP.DomainTargetDetails.DomainFileTarget.coder.json(value)
                case .domainListTarget(let value): try Amazon.Ads.DSP.DomainTargetDetails.DomainListTarget.coder.json(value)
                case .domainNameTarget(let value): try Amazon.Ads.DSP.DomainTargetDetails.DomainNameTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.DomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertiserDomainList: Hashable, Sendable, JSON.Coded {
        @Named("advertiserDomainList")
        public var advertiserDomainList: Amazon.Ads.DSP.AdvertiserDomainList

        public init(advertiserDomainList: Amazon.Ads.DSP.AdvertiserDomainList) {
            self.advertiserDomainList = advertiserDomainList
        }
    }
}

extension Amazon.Ads.DSP.DomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainFileTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainFileTarget")
        public var domainFileTarget: Amazon.Ads.DSP.DomainFileTarget

        public init(domainFileTarget: Amazon.Ads.DSP.DomainFileTarget) {
            self.domainFileTarget = domainFileTarget
        }
    }
}

extension Amazon.Ads.DSP.DomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainListTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainListTarget")
        public var domainListTarget: Amazon.Ads.DSP.DomainListTarget

        public init(domainListTarget: Amazon.Ads.DSP.DomainListTarget) {
            self.domainListTarget = domainListTarget
        }
    }
}

extension Amazon.Ads.DSP.DomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainNameTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainNameTarget")
        public var domainNameTarget: Amazon.Ads.DSP.DomainNameTarget

        public init(domainNameTarget: Amazon.Ads.DSP.DomainNameTarget) {
            self.domainNameTarget = domainNameTarget
        }
    }
}
