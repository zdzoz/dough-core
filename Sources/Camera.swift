//
//  File.swift
//  DoughCore
//
//  Created by Oskar Zdziarski on 4/19/25.
//

import Foundation
import MetalKit

public class Camera {
    public var position: simd_float3

    struct Axis {
        var direction: simd_float3 = .zero
        var up: simd_float3 = .zero
        var right: simd_float3 = .zero
    }
    private(set) var axis: Axis = .init()

    public init(_ position: simd_float3, target: simd_float3, up: simd_float3 = .z) {
        self.position = position
        self.axis.direction = normalize(target - self.position)
        self.axis.right = normalize(cross(self.axis.direction, up))
        self.axis.up = normalize(cross(self.axis.right, self.axis.direction))
        if up == .z {
            InputManager.shared.register(TouchMove.self) {(x, y) in
                self.position.x -= x
                self.position.z += y
            }
        } else {
            InputManager.shared.register(TouchMove.self) {(x, y) in
                self.position.x -= x
                self.position.y -= y
            }
        }
    }
}
