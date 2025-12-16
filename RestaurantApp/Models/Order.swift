//
//  Order.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

import Foundation

struct Order: Identifiable, Codable {
    let id: UUID
    let customerName: String
    let items: [String]
    var status: OrderStatus
    let createdAt: Date
    
    init(customerName: String, items: [String]) {
        self.id = UUID()
        self.customerName = customerName
        self.items = items
        self.status = .queued
        self.createdAt = Date()
    }
}
