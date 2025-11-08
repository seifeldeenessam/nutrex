//
//  Item.swift
//  Nutrex
//
//  Created by Seif Eldeen Essam on 08/11/2025.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
