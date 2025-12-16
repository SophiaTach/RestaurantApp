//
//  Chef.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

actor Chef {
    private let orderQueue: OrderQueue
    
    init(orderQueue: OrderQueue) {
        self.orderQueue = orderQueue
    }
    
    // Главный метод обработки заказов
    func startCooking() async {
        print("👨‍🍳 Повар начал работу")
        
        while !Task.isCancelled {
            if let order = await orderQueue.takeNextOrder() {
                await OrderManager.shared.updateOrderStatus(orderId: order.id, status: .preparing)
                
                // Запускаем приготовление в отдельной таске (параллельно)
                Task {
                    await self.cookAndDeliver(order)
                }
            } else {
                // Если заказов нет, ждем немного
                try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 секунда
            }
        }
    }
    
    // Приготовить и передать на доставку
    private func cookAndDeliver(_ order: Order) async {
        print("👨‍🍳 Начинаю готовить заказ для \(order.customerName)")
        
        // Имитируем время приготовления (3-7 секунд)
        let preparationTime = UInt64.random(in: 3...7) * 1_000_000_000
        try? await Task.sleep(nanoseconds: preparationTime)
        
        print("✅ Заказ для \(order.customerName) готов! Передаю курьеру.")
        
        // Передаем заказ курьеру
        await DeliveryService.shared.deliverOrder(order)
    }
}
