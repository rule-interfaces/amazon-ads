import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products.Global {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Amazon.Ads.Sponsored.Products.Global.Error.Code
        public var message: String
        @Named("fieldLocation")
        public var fieldLocation: String?
        public var marketplace: Amazon.Ads.Sponsored.Products.Global.Error.Marketplace?

        public init(code: Amazon.Ads.Sponsored.Products.Global.Error.Code, message: String, fieldLocation: String? = nil, marketplace: Amazon.Ads.Sponsored.Products.Global.Error.Marketplace? = nil) {
            self.code = code
            self.message = message
            self.fieldLocation = fieldLocation
            self.marketplace = marketplace
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTION_NOT_SUPPORTED": .actionNotSupported
            case "ACTIVE_RESOURCE_LIMIT_EXCEEDED": .activeResourceLimitExceeded
            case "ARCHIVED_PARENT_CANNOT_CREATE": .archivedParentCannotCreate
            case "ARCHIVED_PARENT_CANNOT_EDIT": .archivedParentCannotEdit
            case "ARCHIVED_RESOURCE_CANNOT_EDIT": .archivedResourceCannotEdit
            case "AUTOCREATED_ENTITY_CANNOT_EDIT": .autocreatedEntityCannotEdit
            case "BAD_REQUEST": .badRequest
            case "CONFLICT": .conflict
            case "CONTENT_TOO_LARGE": .contentTooLarge
            case "DATE_CANNOT_BE_IN_PAST": .dateCannotBeInPast
            case "DATE_CANNOT_BE_NULL": .dateCannotBeNull
            case "DATE_TOO_SOON": .dateTooSoon
            case "DUPLICATE_FIELD_VALUE_FOUND": .duplicateFieldValueFound
            case "DUPLICATE_RESOURCE_ID_FOUND": .duplicateResourceIdFound
            case "DURATION_TOO_SHORT": .durationTooShort
            case "FEATURE_DISCONTINUED": .featureDiscontinued
            case "FIELD_SIZE_IS_ABOVE_MAXIMUM_LIMIT": .fieldSizeIsAboveMaximumLimit
            case "FIELD_SIZE_IS_BELOW_MINIMUM_LIMIT": .fieldSizeIsBelowMinimumLimit
            case "FIELD_SIZE_IS_OUT_OF_RANGE": .fieldSizeIsOutOfRange
            case "FIELD_VALUE_CANNOT_EDIT": .fieldValueCannotEdit
            case "FIELD_VALUE_CONTAINS_BLOCKLISTED_WORDS": .fieldValueContainsBlocklistedWords
            case "FIELD_VALUE_CONTAINS_INVALID_CHARACTERS": .fieldValueContainsInvalidCharacters
            case "FIELD_VALUE_IS_ABOVE_MAXIMUM_LIMIT": .fieldValueIsAboveMaximumLimit
            case "FIELD_VALUE_IS_BELOW_MINIMUM_LIMIT": .fieldValueIsBelowMinimumLimit
            case "FIELD_VALUE_IS_EMPTY": .fieldValueIsEmpty
            case "FIELD_VALUE_IS_INVALID": .fieldValueIsInvalid
            case "FIELD_VALUE_IS_NULL": .fieldValueIsNull
            case "FIELD_VALUE_IS_OUT_OF_RANGE": .fieldValueIsOutOfRange
            case "FIELD_VALUE_MISMATCH": .fieldValueMismatch
            case "FIELD_VALUE_MUST_BE_EMPTY_OR_NULL": .fieldValueMustBeEmptyOrNull
            case "FIELD_VALUE_NOT_FOUND": .fieldValueNotFound
            case "FIELD_VALUE_NOT_UNIQUE": .fieldValueNotUnique
            case "FORBIDDEN": .forbidden
            case "INTERNAL_ERROR": .internalError
            case "NOT_FOUND": .notFound
            case "PAYMENT_ISSUE": .paymentIssue
            case "PRODUCT_INELIGIBLE": .productIneligible
            case "RESOURCE_DOES_NOT_BELONG_TO_PARENT": .resourceDoesNotBelongToParent
            case "RESOURCE_ID_NOT_FOUND": .resourceIdNotFound
            case "RESOURCE_IS_EMPTY": .resourceIsEmpty
            case "RESOURCE_IS_IN_TERMINAL_STATE": .resourceIsInTerminalState
            case "RESOURCE_IS_NULL": .resourceIsNull
            case "TOO_MANY_REQUESTS": .tooManyRequests
            case "TOTAL_RESOURCE_LIMIT_EXCEEDED": .totalResourceLimitExceeded
            case "UNAUTHORIZED": .unauthorized
            case "UNSUPPORTED_MARKETPLACE": .unsupportedMarketplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionNotSupported: "ACTION_NOT_SUPPORTED"
        case .activeResourceLimitExceeded: "ACTIVE_RESOURCE_LIMIT_EXCEEDED"
        case .archivedParentCannotCreate: "ARCHIVED_PARENT_CANNOT_CREATE"
        case .archivedParentCannotEdit: "ARCHIVED_PARENT_CANNOT_EDIT"
        case .archivedResourceCannotEdit: "ARCHIVED_RESOURCE_CANNOT_EDIT"
        case .autocreatedEntityCannotEdit: "AUTOCREATED_ENTITY_CANNOT_EDIT"
        case .badRequest: "BAD_REQUEST"
        case .conflict: "CONFLICT"
        case .contentTooLarge: "CONTENT_TOO_LARGE"
        case .dateCannotBeInPast: "DATE_CANNOT_BE_IN_PAST"
        case .dateCannotBeNull: "DATE_CANNOT_BE_NULL"
        case .dateTooSoon: "DATE_TOO_SOON"
        case .duplicateFieldValueFound: "DUPLICATE_FIELD_VALUE_FOUND"
        case .duplicateResourceIdFound: "DUPLICATE_RESOURCE_ID_FOUND"
        case .durationTooShort: "DURATION_TOO_SHORT"
        case .featureDiscontinued: "FEATURE_DISCONTINUED"
        case .fieldSizeIsAboveMaximumLimit: "FIELD_SIZE_IS_ABOVE_MAXIMUM_LIMIT"
        case .fieldSizeIsBelowMinimumLimit: "FIELD_SIZE_IS_BELOW_MINIMUM_LIMIT"
        case .fieldSizeIsOutOfRange: "FIELD_SIZE_IS_OUT_OF_RANGE"
        case .fieldValueCannotEdit: "FIELD_VALUE_CANNOT_EDIT"
        case .fieldValueContainsBlocklistedWords: "FIELD_VALUE_CONTAINS_BLOCKLISTED_WORDS"
        case .fieldValueContainsInvalidCharacters: "FIELD_VALUE_CONTAINS_INVALID_CHARACTERS"
        case .fieldValueIsAboveMaximumLimit: "FIELD_VALUE_IS_ABOVE_MAXIMUM_LIMIT"
        case .fieldValueIsBelowMinimumLimit: "FIELD_VALUE_IS_BELOW_MINIMUM_LIMIT"
        case .fieldValueIsEmpty: "FIELD_VALUE_IS_EMPTY"
        case .fieldValueIsInvalid: "FIELD_VALUE_IS_INVALID"
        case .fieldValueIsNull: "FIELD_VALUE_IS_NULL"
        case .fieldValueIsOutOfRange: "FIELD_VALUE_IS_OUT_OF_RANGE"
        case .fieldValueMismatch: "FIELD_VALUE_MISMATCH"
        case .fieldValueMustBeEmptyOrNull: "FIELD_VALUE_MUST_BE_EMPTY_OR_NULL"
        case .fieldValueNotFound: "FIELD_VALUE_NOT_FOUND"
        case .fieldValueNotUnique: "FIELD_VALUE_NOT_UNIQUE"
        case .forbidden: "FORBIDDEN"
        case .internalError: "INTERNAL_ERROR"
        case .notFound: "NOT_FOUND"
        case .paymentIssue: "PAYMENT_ISSUE"
        case .productIneligible: "PRODUCT_INELIGIBLE"
        case .resourceDoesNotBelongToParent: "RESOURCE_DOES_NOT_BELONG_TO_PARENT"
        case .resourceIdNotFound: "RESOURCE_ID_NOT_FOUND"
        case .resourceIsEmpty: "RESOURCE_IS_EMPTY"
        case .resourceIsInTerminalState: "RESOURCE_IS_IN_TERMINAL_STATE"
        case .resourceIsNull: "RESOURCE_IS_NULL"
        case .tooManyRequests: "TOO_MANY_REQUESTS"
        case .totalResourceLimitExceeded: "TOTAL_RESOURCE_LIMIT_EXCEEDED"
        case .unauthorized: "UNAUTHORIZED"
        case .unsupportedMarketplace: "UNSUPPORTED_MARKETPLACE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Error.Marketplace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AE": .ae
            case "AU": .au
            case "BE": .be
            case "BR": .br
            case "CA": .ca
            case "DE": .de
            case "EG": .eg
            case "ES": .es
            case "FR": .fr
            case "GB": .gb
            case "IN": .`in`
            case "IT": .it
            case "JP": .jp
            case "MX": .mx
            case "NL": .nl
            case "PL": .pl
            case "SA": .sa
            case "SE": .se
            case "SG": .sg
            case "TR": .tr
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ae: "AE"
        case .au: "AU"
        case .be: "BE"
        case .br: "BR"
        case .ca: "CA"
        case .de: "DE"
        case .eg: "EG"
        case .es: "ES"
        case .fr: "FR"
        case .gb: "GB"
        case .`in`: "IN"
        case .it: "IT"
        case .jp: "JP"
        case .mx: "MX"
        case .nl: "NL"
        case .pl: "PL"
        case .sa: "SA"
        case .se: "SE"
        case .sg: "SG"
        case .tr: "TR"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionNotSupported
        case activeResourceLimitExceeded
        case archivedParentCannotCreate
        case archivedParentCannotEdit
        case archivedResourceCannotEdit
        case autocreatedEntityCannotEdit
        case badRequest
        case conflict
        case contentTooLarge
        case dateCannotBeInPast
        case dateCannotBeNull
        case dateTooSoon
        case duplicateFieldValueFound
        case duplicateResourceIdFound
        case durationTooShort
        case featureDiscontinued
        case fieldSizeIsAboveMaximumLimit
        case fieldSizeIsBelowMinimumLimit
        case fieldSizeIsOutOfRange
        case fieldValueCannotEdit
        case fieldValueContainsBlocklistedWords
        case fieldValueContainsInvalidCharacters
        case fieldValueIsAboveMaximumLimit
        case fieldValueIsBelowMinimumLimit
        case fieldValueIsEmpty
        case fieldValueIsInvalid
        case fieldValueIsNull
        case fieldValueIsOutOfRange
        case fieldValueMismatch
        case fieldValueMustBeEmptyOrNull
        case fieldValueNotFound
        case fieldValueNotUnique
        case forbidden
        case internalError
        case notFound
        case paymentIssue
        case productIneligible
        case resourceDoesNotBelongToParent
        case resourceIdNotFound
        case resourceIsEmpty
        case resourceIsInTerminalState
        case resourceIsNull
        case tooManyRequests
        case totalResourceLimitExceeded
        case unauthorized
        case unsupportedMarketplace
        case other(String)
    }
}

extension Amazon.Ads.Sponsored.Products.Global.Error {
    public enum Marketplace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ae
        case au
        case be
        case br
        case ca
        case de
        case eg
        case es
        case fr
        case gb
        case `in`
        case it
        case jp
        case mx
        case nl
        case pl
        case sa
        case se
        case sg
        case tr
        case us
        case other(String)
    }
}
