//
//  OrderRowView.swift
//  RestaurantApp
//
//  Created by Софья Тащян on 13.11.2025.
//

import SwiftUICore

struct OrderRowView: View {
    let order: Order
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(order.customerName)
                    .font(.headline)
                Spacer()
                Text(statusEmoji(for: order.status))
            }
            
            Text(order.items.joined(separator: ", "))
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            HStack {
                Text(order.status.rawValue)
                    .font(.caption)
                    .foregroundColor(statusColor(for: order.status))
                
                Spacer()
                
                Text(timeFormatter.string(from: order.createdAt))
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 4)
    }
    
    private func statusEmoji(for status: OrderStatus) -> String {
        switch status {
        case .queued: return "⏳"
        case .preparing: return "👨‍🍳"
        case .delivering: return "🚴"
        case .delivered: return "✅"
        }
    }
    
    private func statusColor(for status: OrderStatus) -> Color {
        switch status {
        case .queued: return .orange
        case .preparing: return .blue
        case .delivering: return .purple
        case .delivered: return .green
        }
    }
    
    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter
    }
}
