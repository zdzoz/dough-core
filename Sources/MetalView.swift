//
//  File.swift
//  DoughCore
//
//  Created by Oskar Zdziarski on 4/19/25.
//

import Foundation
import MetalKit
import Collections

public class MetalView: MTKView {
    // FIXME: implement input manager with input queue
    
    override public func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
    }
    
    override public func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        for touch in touches {
            let pre = touch.previousLocation(in: self)
            let loc = touch.location(in: self)
            let deltax = Float(loc.x - pre.x) / 2076.0
            var deltay = Float(loc.y - pre.y)
            deltay = 0
            InputManager.shared.notify(TouchMove.self, (deltax, deltay))
        }
        //            print("deltaX: \(deltax), \(deltay)")
    }
    
    override public func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let touch = touches.first {
            let loc = touch.location(in: self)
            //            let end = Touch(x: Float(loc.x), z: Float(loc.y))
            //            touchQueue.append((start, end))
            
        }
    }
}
