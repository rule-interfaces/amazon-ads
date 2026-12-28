import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreativeStatus: Hashable, Sendable, JSON.Coded {
        @Named("moderationStatus")
        public var moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus.ModerationStatus

        public init(moderationStatus: Amazon.Ads.Sponsored.Brands.CreativeStatus.ModerationStatus) {
            self.moderationStatus = moderationStatus
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreativeStatus.ModerationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED_WITH_EXCEPTIONS": .approvedWithExceptions
            case "PENDING_TRANSLATION": .pendingTranslation
            case "PUBLISHED": .published
            case "REJECTED_BY_MODERATION": .rejectedByModeration
            case "SUBMITTED_FOR_MODERATION": .submittedForModeration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approvedWithExceptions: "APPROVED_WITH_EXCEPTIONS"
        case .pendingTranslation: "PENDING_TRANSLATION"
        case .published: "PUBLISHED"
        case .rejectedByModeration: "REJECTED_BY_MODERATION"
        case .submittedForModeration: "SUBMITTED_FOR_MODERATION"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Brands.CreativeStatus {
    public enum ModerationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approvedWithExceptions
        case pendingTranslation
        case published
        case rejectedByModeration
        case submittedForModeration
        case other(String)
    }
}
