import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeviceTarget: Hashable, Sendable, JSON.Coded {
        @Named("deviceType")
        public var deviceType: Amazon.Ads.DSP.CreateDeviceTarget.DeviceType
        @Named("deviceOrientation")
        public var deviceOrientation: Amazon.Ads.DSP.CreateDeviceTarget.DeviceOrientation?
        @Named("mobileDevice")
        public var mobileDevice: Amazon.Ads.DSP.CreateDeviceTarget.MobileDevice?
        @Named("mobileEnvironment")
        public var mobileEnvironment: Amazon.Ads.DSP.CreateDeviceTarget.MobileEnvironment?
        @Named("mobileOs")
        public var mobileOs: Amazon.Ads.DSP.CreateDeviceTarget.MobileOs?

        public init(
            deviceType: Amazon.Ads.DSP.CreateDeviceTarget.DeviceType,
            deviceOrientation: Amazon.Ads.DSP.CreateDeviceTarget.DeviceOrientation? = nil,
            mobileDevice: Amazon.Ads.DSP.CreateDeviceTarget.MobileDevice? = nil,
            mobileEnvironment: Amazon.Ads.DSP.CreateDeviceTarget.MobileEnvironment? = nil,
            mobileOs: Amazon.Ads.DSP.CreateDeviceTarget.MobileOs? = nil
        ) {
            self.deviceType = deviceType
            self.deviceOrientation = deviceOrientation
            self.mobileDevice = mobileDevice
            self.mobileEnvironment = mobileEnvironment
            self.mobileOs = mobileOs
        }
    }
}

extension Amazon.Ads.DSP.CreateDeviceTarget.DeviceOrientation {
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

extension Amazon.Ads.DSP.CreateDeviceTarget.DeviceType {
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

extension Amazon.Ads.DSP.CreateDeviceTarget.MobileDevice {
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

extension Amazon.Ads.DSP.CreateDeviceTarget.MobileEnvironment {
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

extension Amazon.Ads.DSP.CreateDeviceTarget.MobileOs {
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

extension Amazon.Ads.DSP.CreateDeviceTarget {
    public enum DeviceOrientation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case landscape
        case portrait
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDeviceTarget {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectedDevice
        case connectedTv
        case desktop
        case mobile
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDeviceTarget {
    public enum MobileDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ipad
        case iphone
        case kindleFire
        case kindleFireHd
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDeviceTarget {
    public enum MobileEnvironment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case web
        case other(String)
    }
}

extension Amazon.Ads.DSP.CreateDeviceTarget {
    public enum MobileOs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}
