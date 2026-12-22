//
//  Copyright © 2027 sroik. All rights reserved.
//

import Foundation

#if os(iOS)
import UIKit
#endif

public enum Runtime {
    #if os(iOS)
        public static let isPhone: Bool = UIDevice.current.userInterfaceIdiom == .phone
        public static let isPad: Bool = UIDevice.current.userInterfaceIdiom == .pad
    #endif

    public static var isSimulator: Bool {
        #if targetEnvironment(simulator)
            return true
        #else
            return false
        #endif
    }

    public static var isTests: Bool {
        return ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
    }

    public static var isPreview: Bool {
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }
}
