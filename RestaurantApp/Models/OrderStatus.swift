//
//  OrderStatus.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

enum OrderStatus: String, Codable, CaseIterable {
    case queued = "В очереди"
    case preparing = "Готовится"
    case delivering = "Доставляется"
    case delivered = "Доставлено"
}
