public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonAdsDSPContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var commitments: AmazonAdsDSPContracts.API.Commitments { get }
            var adAssociations: AmazonAdsDSPContracts.API.AdAssociations { get }
            var adGroups: AmazonAdsDSPContracts.API.AdGroups { get }
            var ads: AmazonAdsDSPContracts.API.Ads { get }
            var campaigns: AmazonAdsDSPContracts.API.Campaigns { get }
            var geoLocations: AmazonAdsDSPContracts.API.GeoLocations { get }
            var locationIndexes: AmazonAdsDSPContracts.API.LocationIndexes { get }
            var targets: AmazonAdsDSPContracts.API.Targets { get }
            var campaignForecasts: AmazonAdsDSPContracts.API.CampaignForecasts { get }
            var commitmentSpends: AmazonAdsDSPContracts.API.CommitmentSpends { get }
        }
    }
}

extension AmazonAdsDSPContracts.API: HTTP.Interface {}
