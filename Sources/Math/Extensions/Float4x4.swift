//
//  Float4x4.swift
//  dough
//
//  Created by Oskar Zdziarski on 4/9/25.
//

import MetalKit

public extension float4x4 {
    
    // TRANSLATE
    static func translate(_ matrix: float4x4, vec: simd_float3) -> float4x4 {
        var res = matrix
        res[3] = matrix[0] * vec.x + matrix[1] * vec.y + matrix[2] * vec.z + matrix[3]
        return res
    }
    
    func translate(vec: simd_float3) -> float4x4 {
        return float4x4.translate(self, vec: vec)
    }
    
    func translate(_ x: simd_float1, _ y: simd_float1, _ z: simd_float1) -> float4x4 {
        return self.translate(vec: [x, y, z])
    }
    
    func translate(x: simd_float1 = 0, y: simd_float1 = 0, z: simd_float1 = 0) -> float4x4 {
        return self.translate(vec: [x, y, z])
    }
    
    // SCALE
    // TODO: review
    static func scale(_ matrix: float4x4, vec: simd_float3) -> float4x4 {
        var res = matrix
        res[0] = matrix[0] * vec.x
        res[1] = matrix[1] * vec.y
        res[2] = matrix[2] * vec.z
        res[3] = matrix[3]
        return res
    }
    
    func scale(vec: simd_float3) -> float4x4 {
        return float4x4.scale(self, vec: vec)
    }
    
    func scale(_ x: simd_float1, _ y: simd_float1, _ z: simd_float1) -> float4x4 {
        return self.scale(vec: [x, y, z])
    }
    func scale(x: simd_float1 = 1.0, y: simd_float1 = 1.0, z: simd_float1 = 1.0) -> float4x4 {
        return self.scale(vec: [x, y, z])
    }
    
    func scale(_ scalar: simd_float1) -> float4x4 {
        return self.scale(vec: [scalar, scalar, scalar])
    }
    
    // ROTATION
    // M =
    // m00 m01 m02 m03
    // m10 m11 m12 m13
    // m20 m21 m22 m23
    // m30 m31 m32 m33
    
    // R =
    // r00 r01 r02 r03
    // r10 r11 r12 r13
    // r20 r21 r22 r23
    // r30 r31 r32 r33
    //
    // R = M x R
    //
    // https://en.wikipedia.org/wiki/Rotation_matrix
    // https://www.youtube.com/watch?v=gRVxv8kWl0Q
    // https://learnopengl.com/Getting-started/Transformations
    static func rotate<T: BinaryFloatingPoint>(_ matrix: float4x4, angle: T, axis: simd_float3) -> float4x4 {
        let angle = Float(angle)
        let s = sin(angle)
        let c = cos(angle)

        let axis = normalize(axis)
        let temp = axis * (1 - c)

        var rotation = float4x4(1.0)
        rotation[0].x = c + axis.x * temp.x
        rotation[0].y = axis.y * temp.x + axis.z * s
        rotation[0].z = axis.z * temp.x - axis.y * s

        rotation[1].x = axis.x * temp.y - axis.z * s
        rotation[1].y = c + axis.y * temp.y
        rotation[1].z = axis.z * temp.y + axis.x * s

        rotation[2].x = axis.x * temp.z + axis.y * s
        rotation[2].y = axis.y * temp.z - axis.x * s
        rotation[2].z = c + axis.z * temp.z

        var res = float4x4(1.0)
        res[0] = matrix[0] * rotation[0].x + matrix[1] * rotation[0].y + matrix[2] * rotation[0].z
        res[1] = matrix[0] * rotation[1].x + matrix[1] * rotation[1].y + matrix[2] * rotation[1].z
        res[2] = matrix[0] * rotation[2].x + matrix[1] * rotation[2].y + matrix[2] * rotation[2].z
        res[3] = matrix[3]
        return res
    }
    
    func rotate<T: BinaryFloatingPoint>(_ angle: T, axis: simd_float3) -> float4x4 {
        return float4x4.rotate(self, angle: angle, axis: axis)
    }
    
    func rotate<T: BinaryFloatingPoint>(angle: T, axis: simd_float3) -> float4x4 {
        return float4x4.rotate(self, angle: angle, axis: axis)
    }
}

public extension simd_float3 {
    static let x = simd_float3(1.0, 0.0, 0.0)
    static let y = simd_float3(0.0, 1.0, 0.0)
    static let z = simd_float3(0.0, 0.0, 1.0)
}
