//
//  InputManager.swift
//  dough-core
//
//  Created by Oskar Zdziarski on 4/21/25.
//

import Foundation

final public class InputManager {
    nonisolated(unsafe) public static let shared: InputManager = { InputManager() }()
    
    private var listeners: [ObjectIdentifier : [Any]] = [:]
    private var lock = NSLock()
    
    private init() {}
    
    func register<E: InputEvent>(_ type: E.Type, listener: @escaping (E.Payload) -> Void) -> UUID {
        let uuid = UUID()
        
        lock.lock()
        listeners[E.id, default: []].append((uuid, listener))
        lock.unlock()
        
        return uuid
    }
    
    func notify<E: InputEvent>(_ type: E.Type, _ payload: E.Payload) {
        lock.lock()
        let matched = listeners[E.id]?.compactMap {
            return ($0 as? (UUID, (E.Payload) -> Void))?.1
        } ?? []
        lock.unlock()
        for listener in matched {
            listener(payload)
        }
    }
    
    func remove<E: InputEvent>(_ type: E.Type, id: UUID) {
        lock.lock()
        listeners[E.id]?.removeAll {
            guard let (storedID, _) = $0 as? (UUID, Any) else { return false }
            return storedID == id
        }
        lock.unlock()
    }
}

protocol InputEvent {
    associatedtype Payload
    static var id: ObjectIdentifier { get }
}

public struct TouchMove: InputEvent {
    typealias Payload = (Float, Float)
    static let id = ObjectIdentifier(Self.self)
}
