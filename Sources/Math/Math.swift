//
//  DoughMath.swift
//  dough
//
//  Created by Oskar Zdziarski on 4/10/25.
//

import Foundation
import MetalKit

public struct Math {
    
    // Reference: https://www.songho.ca/opengl/gl_projectionmatrix.html#ortho
    static public func orthographicProjection(left l: Float, right r: Float, bot b: Float, top t: Float, zNear n: Float, zFar f: Float) -> float4x4 {
        var proj = float4x4(1.0)
        
        proj[0].x = -2 / (l - r)
        proj[3].x = (l + r) / (l - r)

        proj[1].y = -2 / (b - t)
        proj[3].y = (b + t) / (b - t)

        proj[2].z = 1 / (n - f);
        proj[3].z = n / (n - f)

        return proj
    }
    
    // Left hand
//    static public func orthographicProjection(left l: Float, right r: Float, top t: Float, bot b: Float, zNear n: Float, zFar f: Float) -> float4x4 {
//        var proj = float4x4(1.0)
//        
//        proj[0].x = -2 / (l - r)
//        proj[3].x = (l + r) / (l - r)
//
//        proj[1].y = -2 / (b - t)
//        proj[3].y = (b + t) / (b - t)
//
//        proj[2].z = -1 / (n - f) // causes left handedness
//        proj[3].z = n / (n - f)
//
//        return proj
//    }
    
    static public func perspectiveProjection<T: BinaryFloatingPoint>(fov: T, aspect: T, near: T, far: T) -> float4x4 {
        let tanHalfFov = tan(Float(fov) / 2.0)
        
        var res = float4x4(0.0)
        // Y up
//        res[0].x = 1.0 / (Float(aspect) * tanHalfFov)
//        res[1].y = 1.0 / tanHalfFov
//        res[2].z = Float(far / (near - far))
//        res[2].w = -1
//        res[3].z = Float((far * near) / (near - far))
        // Z up
        res[0].x = 1.0 / (Float(aspect) * tanHalfFov)
        res[1].z = Float(far / (far - near))
        res[1].w = 1.0
        res[2].y = 1.0 / tanHalfFov
        res[3].z = Float((far * near) / (near - far))
        return res
    }
    
    static public func degreeToRadians<T: BinaryFloatingPoint>(_ angle: T) -> T {
        return angle * .pi / 180.0
    }
    
    static public func radiansToDegrees<T: BinaryFloatingPoint>(_ angle: T) -> T {
        return angle * 180.0 / .pi
    }
}
