//
//  CheckoutView.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//
import SwiftUI

struct CheckoutView: View {
    
    // This reaches out to the app's memory to pull in our active shopping cart.
    @EnvironmentObject var cart: CartManager
    
    
    var body: some View {
        VStack(spacing: 0) {
            List {
                ForEach(cart.items) { item in
                    VStack(alignment: .leading, spacing: 10) {
                        
                        HStack {
                            Image(item.coffee.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipped()
                                .cornerRadius(8)
                            
                            VStack(alignment: .leading) {
                                Text(item.coffee.name)
                                    .font(.headline)
                                
                                Text("$\(item.coffee.price, specifier: "%.2f")")
                                    .foregroundColor(.green)
                            }
                            
                            Spacer()
                        }
                        //   binding bridges structural loop also backs to the CartManager state store.
                        Stepper(
                            "Quantity: \(item.qty)",
                            value: Binding(
                                get: { item.qty },
                                set: { newValue in
                                    cart.updateQty(for: item, qty: newValue)
                                }
                            ),
                            in: 1...10
                        )
                        
                        Text("Subtotal: $\(item.coffee.price * Double(item.qty), specifier: "%.2f")")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 4)
                }
                //swipe to remove the item from cart
                .onDelete(perform: cart.removeItem)
            }
                
            VStack(spacing: 12) {
                HStack {
                    Text("Total")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    Text("$\(cart.total, specifier: "%.2f")")
                        .font(.title2)
                        .foregroundColor(.green)
                        .fontWeight(.bold)
                }
                
                /// This Lands the active shopping cart down to the next screen
                NavigationLink {
                    OrderConfirmedView()
                        .environmentObject(cart)
                } label: {

                    Text("Checkout")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)

                }
                
            }
            .padding()
            .background(Color(.systemGroupedBackground))
        }
        .navigationTitle("Your Cart")
    }
}

#Preview {
    NavigationStack {
        CheckoutView()
            .environmentObject(CartManager())
    }
}
