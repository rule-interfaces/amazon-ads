public import Amazon_Ads_DSP_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDomainTarget: Hashable, Sendable, JSON.Coded {
        @Named("domainTargetDetails")
        public var domainTargetDetails: Amazon.Ads.DSP.CreateDomainTargetDetails
        @Named("domainTargetType")
        public var domainTargetType: Amazon.Ads.DSP.CreateDomainTarget.DomainTargetType

        public init(domainTargetDetails: Amazon.Ads.DSP.CreateDomainTargetDetails, domainTargetType: Amazon.Ads.DSP.CreateDomainTarget.DomainTargetType) {
            self.domainTargetDetails = domainTargetDetails
            self.domainTargetType = domainTargetType
        }
    }
}

extension Amazon.Ads.DSP.CreateDomainTarget.DomainTargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_DOMAIN_LIST": .advertiserDomainList
            case "DOMAIN_FILE": .domainFile
            case "DOMAIN_LIST": .domainList
            case "DOMAIN_NAME": .domainName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserDomainList: "ADVERTISER_DOMAIN_LIST"
        case .domainFile: "DOMAIN_FILE"
        case .domainList: "DOMAIN_LIST"
        case .domainName: "DOMAIN_NAME"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.CreateDomainTarget {
    public enum DomainTargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserDomainList
        case domainFile
        case domainList
        case domainName
        case other(String)
    }
}
