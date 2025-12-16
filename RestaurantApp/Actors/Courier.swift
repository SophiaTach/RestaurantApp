//
//  Courier.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

actor Courier {
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func deliver(order: Order) async {
        print("🚴 \(name) начал доставку заказа для \(order.customerName)")
        
        let deliveryTime = UInt64.random(in: 2...5) * 1_000_000_000
        try? await Task.sleep(nanoseconds: deliveryTime)
        
        await OrderManager.shared.updateOrderStatus(orderId: order.id, status: .delivered)
        
        print("✅ \(name) доставил заказ для \(order.customerName)!")
    }
}
