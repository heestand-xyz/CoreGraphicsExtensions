import CoreGraphics

extension CGSize {
    
    public enum Placement {
        case stretch
        case fit
        case fill
        case fixed
    }
    
    /// Place in resolution with rounding to pixels.
    public func pixelPlace(in resolution: CGSize, placement: Placement, roundToPixels: Bool = true) -> CGSize {
        placed(in: resolution, placement: placement, roundToPixels: true)
    }
    
    /// Place in resolution without rounding to pixels.
    public func subPixelPlace(in resolution: CGSize, placement: Placement) -> CGSize {
        placed(in: resolution, placement: placement, roundToPixels: false)
    }
    
    @available(*, deprecated, message: "Please use pixelPlace or subPixelPlace")
    public func place(in resolution: CGSize, placement: Placement, roundToPixels: Bool = true) -> CGSize {
        placed(in: resolution, placement: placement, roundToPixels: roundToPixels)
    }

    private func placed(in resolution: CGSize, placement: Placement, roundToPixels: Bool) -> CGSize {
       
        var resolution: CGSize = {
            switch placement {
            case .fit:
                return CGSize(width: width / resolution.width > height / resolution.height ? resolution.width : width * (resolution.height / height),
                              height: width / resolution.width < height / resolution.height ? resolution.height : height * (resolution.width / width))
            case .fill:
                return CGSize(width: width / resolution.width < height / resolution.height ? resolution.width : width * (resolution.height / height),
                              height: width / resolution.width > height / resolution.height ? resolution.height : height * (resolution.width / width))
            case .fixed:
                return self
            case .stretch:
                return resolution
            }
        }()
        
        if roundToPixels {
            resolution = CGSize(width: round(resolution.width),
                                height: round(resolution.height))
        }
        
        return resolution
    }
}
