//
//  OrderConfirmedView.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI

struct OrderConfirmedView: View {
    // Connects to the shared shopping cart so we can reset it after the purchase.
    @EnvironmentObject var cart: CartManager
    // A built-in SwiftUI tool used to close this screen and go back to the previous view.
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)
            
            Text("Order Confirmed")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Your Tim Hortons order has been placed.")
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
            
            Button("Done") {
                cart.clear()
                dismiss()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
        .navigationTitle("Confirmation")
    }
}

#Preview {
    NavigationStack {
        OrderConfirmedView()
            .environmentObject(CartManager())
    }
}
