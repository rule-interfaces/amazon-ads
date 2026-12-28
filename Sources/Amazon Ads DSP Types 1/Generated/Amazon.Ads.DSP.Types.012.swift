public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupAdGroupIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupAdProductFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupCampaignIdFilter: Hashable, Sendable, JSON.Coded {
        public var include: [String]

        public init(include: [String]) {
            self.include = include
        }
    }
}
