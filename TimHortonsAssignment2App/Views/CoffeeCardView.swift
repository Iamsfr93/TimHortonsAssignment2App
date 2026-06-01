//
//  CoffeeCardView.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI

struct CoffeeCardView: View {
    let coffee: Coffee
    // This holds the data for the specific drink this card is displaying.
    @EnvironmentObject var cart: CartManager
   
    var body: some View {
        VStack(alignment: .leading, spacing: 10){
            Image(coffee.image)
                .resizable()
                .scaledToFill()
                .frame(height: 100)
                .clipped()
                .cornerRadius(12)
            
            Text(coffee.name)
                .font(.headline)
            
            Text(coffee.coffeeDescription)
                .font(.caption)
                .foregroundColor(.gray)
                .lineLimit(2)
            
            HStack {
                Text("$\(coffee.price, specifier: "%.2f")")
                    .font(.subheadline)
                    .foregroundColor(.green)
                
                Spacer()
                // The action button that triggers the cart manager to save this drink.
                Button {
                    cart.addItem(coffee)
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.brown)
                }
                
            }
            
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(radius: 4)
    }
    
}

#Preview {
    CoffeeCardView(
        coffee: Coffee (
            name: "Coffee",
            coffeeDescription: "Smooth and classic hot coffee.",
            price: 5.33,
            image: "coffee",
            category: "Hot" )
        )
}
