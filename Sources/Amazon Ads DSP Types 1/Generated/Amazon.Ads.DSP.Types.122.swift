import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceTarget: Hashable, Sendable, JSON.Coded {
        @Named("deviceType")
        public var deviceType: Amazon.Ads.DSP.DeviceTarget.DeviceType
        @Named("deviceOrientation")
        public var deviceOrientation: Amazon.Ads.DSP.DeviceTarget.DeviceOrientation?
        @Named("mobileDevice")
        public var mobileDevice: Amazon.Ads.DSP.DeviceTarget.MobileDevice?
        @Named("mobileEnvironment")
        public var mobileEnvironment: Amazon.Ads.DSP.DeviceTarget.MobileEnvironment?
        @Named("mobileOs")
        public var mobileOs: Amazon.Ads.DSP.DeviceTarget.MobileOs?

        public init(
            deviceType: Amazon.Ads.DSP.DeviceTarget.DeviceType,
            deviceOrientation: Amazon.Ads.DSP.DeviceTarget.DeviceOrientation? = nil,
            mobileDevice: Amazon.Ads.DSP.DeviceTarget.MobileDevice? = nil,
            mobileEnvironment: Amazon.Ads.DSP.DeviceTarget.MobileEnvironment? = nil,
            mobileOs: Amazon.Ads.DSP.DeviceTarget.MobileOs? = nil
        ) {
            self.deviceType = deviceType
            self.deviceOrientation = deviceOrientation
            self.mobileDevice = mobileDevice
            self.mobileEnvironment = mobileEnvironment
            self.mobileOs = mobileOs
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget.DeviceOrientation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANDSCAPE": .landscape
            case "PORTRAIT": .portrait
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .landscape: "LANDSCAPE"
        case .portrait: "PORTRAIT"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget.DeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONNECTED_DEVICE": .connectedDevice
            case "CONNECTED_TV": .connectedTv
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connectedDevice: "CONNECTED_DEVICE"
        case .connectedTv: "CONNECTED_TV"
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget.MobileDevice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IPAD": .ipad
            case "IPHONE": .iphone
            case "KINDLE_FIRE": .kindleFire
            case "KINDLE_FIRE_HD": .kindleFireHd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ipad: "IPAD"
        case .iphone: "IPHONE"
        case .kindleFire: "KINDLE_FIRE"
        case .kindleFireHd: "KINDLE_FIRE_HD"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget.MobileEnvironment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP": .app
            case "WEB": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "APP"
        case .web: "WEB"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget.MobileOs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .other(let value): value
        }
    }
}

extension Amazon.Ads.DSP.DeviceTarget {
    public enum DeviceOrientation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case landscape
        case portrait
        case other(String)
    }
}

extension Amazon.Ads.DSP.DeviceTarget {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectedDevice
        case connectedTv
        case desktop
        case mobile
        case other(String)
    }
}

extension Amazon.Ads.DSP.DeviceTarget {
    public enum MobileDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ipad
        case iphone
        case kindleFire
        case kindleFireHd
        case other(String)
    }
}

extension Amazon.Ads.DSP.DeviceTarget {
    public enum MobileEnvironment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case web
        case other(String)
    }
}

extension Amazon.Ads.DSP.DeviceTarget {
    public enum MobileOs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}
