//
//  Copyright © 2027 sroik. All rights reserved.
//

import Foundation

public enum Build {
    public static var isDebug: Bool {
        #if DEBUG
            return true
        #else
            return false
        #endif
    }
}
