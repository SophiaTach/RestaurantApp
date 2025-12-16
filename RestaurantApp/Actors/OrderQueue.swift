//
//  OrderQueue.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//


actor OrderQueue {
    private var orders: [Order] = []
    
    func addOrder(_ order: Order) {
        orders.append(order)
        print("📥 Заказ для \(order.customerName) добавлен в очередь. Всего в очереди: \(orders.count)")
    }
    
    func takeNextOrder() -> Order? {
        guard !orders.isEmpty else { return nil }
        return orders.removeFirst()
    }
    
    var currentOrders: [Order] {
        return orders
    }
    
    var count: Int {
        return orders.count
    }
}
