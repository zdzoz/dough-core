//
//  Double.swift
//  DoughMath
//
//  Created by Oskar Zdziarski on 4/17/25.
//

import Foundation

public extension Double {
    var radians: Double {
        return self * .pi / 180.0
    }
    
    var degrees: Double {
        return self * 180.0 / .pi
    }
}
