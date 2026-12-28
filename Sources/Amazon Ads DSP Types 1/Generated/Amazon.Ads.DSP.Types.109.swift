import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    public enum CreateDomainTargetDetails: Hashable, Sendable, JSON.Coded {
        indirect case domainListTarget(Amazon.Ads.DSP.CreateDomainTargetDetails.DomainListTarget)
        indirect case domainNameTarget(Amazon.Ads.DSP.CreateDomainTargetDetails.DomainNameTarget)
        indirect case domainFileTarget(Amazon.Ads.DSP.CreateDomainTargetDetails.DomainFileTarget)
        indirect case advertiserDomainList(Amazon.Ads.DSP.CreateDomainTargetDetails.AdvertiserDomainList)
        case other(JSON)
    }
}

extension Amazon.Ads.DSP.CreateDomainTargetDetails {
    public static var coder: Amazon.Ads.DSP.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainListTarget"]) { return .domainListTarget(try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainListTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainNameTarget"]) { return .domainNameTarget(try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainNameTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["domainFileTarget"]) { return .domainFileTarget(try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainFileTarget.coder.parse(json: json)) }
                if json.isObject && Amazon.Ads.DSP.has(json, ["advertiserDomainList"]) {
                    return .advertiserDomainList(try Amazon.Ads.DSP.CreateDomainTargetDetails.AdvertiserDomainList.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .domainListTarget(let value): try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainListTarget.coder.json(value)
                case .domainNameTarget(let value): try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainNameTarget.coder.json(value)
                case .domainFileTarget(let value): try Amazon.Ads.DSP.CreateDomainTargetDetails.DomainFileTarget.coder.json(value)
                case .advertiserDomainList(let value): try Amazon.Ads.DSP.CreateDomainTargetDetails.AdvertiserDomainList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.Ads.DSP.CreateDomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainListTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainListTarget")
        public var domainListTarget: Amazon.Ads.DSP.CreateDomainListTarget

        public init(domainListTarget: Amazon.Ads.DSP.CreateDomainListTarget) {
            self.domainListTarget = domainListTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateDomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainNameTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainNameTarget")
        public var domainNameTarget: Amazon.Ads.DSP.CreateDomainNameTarget

        public init(domainNameTarget: Amazon.Ads.DSP.CreateDomainNameTarget) {
            self.domainNameTarget = domainNameTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateDomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainFileTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainFileTarget")
        public var domainFileTarget: Amazon.Ads.DSP.CreateDomainFileTarget

        public init(domainFileTarget: Amazon.Ads.DSP.CreateDomainFileTarget) {
            self.domainFileTarget = domainFileTarget
        }
    }
}

extension Amazon.Ads.DSP.CreateDomainTargetDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertiserDomainList: Hashable, Sendable, JSON.Coded {
        @Named("advertiserDomainList")
        public var advertiserDomainList: Amazon.Ads.DSP.CreateAdvertiserDomainList

        public init(advertiserDomainList: Amazon.Ads.DSP.CreateAdvertiserDomainList) {
            self.advertiserDomainList = advertiserDomainList
        }
    }
}
