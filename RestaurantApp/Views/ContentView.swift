//
//  ContentView.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var orderManager = OrderManager.shared
    @State private var customerName = ""
    @State private var orderItems = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(spacing: 16) {
                    TextField("Имя клиента", text: $customerName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    TextField("Блюда (через запятую)", text: $orderItems)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Добавить заказ") {
                        addNewOrder()
                    }
                    .disabled(customerName.isEmpty || orderItems.isEmpty)
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                
                List {
                    ForEach(OrderStatus.allCases, id: \.self) { status in
                        Section {
                            ForEach(orderManager.ordersByStatus(status)) { order in
                                OrderRowView(order: order)
                            }
                        } header: {
                            HStack {
                                Text(status.rawValue)
                                Spacer()
                                Text("\(orderManager.ordersByStatus(status).count)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
                .listStyle(GroupedListStyle())
            }
            .navigationTitle("🍽 Ресторан")
        }
    }
    
    private func addNewOrder() {
        let items = orderItems.split(separator: ",").map { String($0.trimmingCharacters(in: .whitespaces)) }
        
        Task {
            await orderManager.addOrder(customerName: customerName, items: items)
            
            await MainActor.run {
                customerName = ""
                orderItems = ""
            }
        }
    }
}
