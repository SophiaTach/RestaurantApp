//
//  DeliveryService.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

actor DeliveryService {
    static let shared = DeliveryService()
    private let couriers: [Courier] = [
        Courier(name: "Курьер 1"),
        Courier(name: "Курьер 2")
    ]
    private var currentCourierIndex = 0
    
    private init() {}
    
    func deliverOrder(_ order: Order) async {
        let courier = couriers[currentCourierIndex]
        currentCourierIndex = (currentCourierIndex + 1) % couriers.count
        
        print("🚴 \(courier.name) принимает заказ \(order.id)")
        
        await OrderManager.shared.updateOrderStatus(orderId: order.id, status: .delivering)
        await courier.deliver(order: order)
    }
}
