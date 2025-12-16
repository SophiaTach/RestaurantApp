//
//  OrderManager.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

import Foundation

@MainActor
class OrderManager: ObservableObject {
    static let shared = OrderManager()
    
    @Published private(set) var allOrders: [Order] = []
    private let orderQueue = OrderQueue()
    private let chef: Chef
    private var processingTask: Task<Void, Never>?
    
    private init() {
        self.chef = Chef(orderQueue: orderQueue)
        startOrderProcessing()
    }
    
    // Добавить новый заказ
    func addOrder(customerName: String, items: [String]) async {
        let order = Order(customerName: customerName, items: items)
        
        // Добавляем в локальный список
        await MainActor.run {
            allOrders.append(order)
        }
        
        // Добавляем в очередь обработки
        await orderQueue.addOrder(order)
        
        // Запускаем обработку, если она не активна
        await ensureProcessingIsRunning()
    }
    
    // Обновить статус заказа
    func updateOrderStatus(orderId: UUID, status: OrderStatus) async {
        await MainActor.run {
            if let index = allOrders.firstIndex(where: { $0.id == orderId }) {
                allOrders[index].status = status
                print("Статус обновлен: \(allOrders[index].customerName) -> \(status.rawValue)")
            }
        }
    }
    
    // Запустить обработку заказов
    private func startOrderProcessing() {
        processingTask = Task {
            await chef.startCooking() // 👈 Теперь вызываем правильный метод
        }
    }
    
    // Убедиться, что обработка запущена
    private func ensureProcessingIsRunning() async {
        if processingTask == nil || processingTask?.isCancelled == true {
            print("Перезапускаем обработку заказов...")
            startOrderProcessing()
        }
    }
    
    // Получить заказы по статусу
    func ordersByStatus(_ status: OrderStatus) -> [Order] {
        return allOrders.filter { $0.status == status }
    }
    
    deinit {
        processingTask?.cancel()
    }
}
