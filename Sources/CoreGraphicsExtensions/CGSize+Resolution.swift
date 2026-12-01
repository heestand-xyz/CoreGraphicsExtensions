//
//  Created by Anton Heestand on 2022-04-03.
//

import CoreGraphics

public extension CGSize {
    
    var aspectRatio: CGFloat {
        guard height != 0.0 else { return 1.0 }
        return width / height
    }
    
    var count: Int {
        Int(width) * Int(height)
    }
}

