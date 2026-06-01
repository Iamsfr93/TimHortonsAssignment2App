//
//  ContentView.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var context
    @Query var coffees: [Coffee]
    @StateObject private var cart = CartManager()
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    
    private var categories: [String] {
        let allCategories = coffees.map { $0.category }
        return ["All"] + Array(Set(allCategories)).sorted()
    }
    
    private var filteredCoffees: [Coffee] {
        coffees.filter { coffee in
            (selectedCategory == "All" || coffee.category == selectedCategory) &&
            (searchText.isEmpty || coffee.name.localizedCaseInsensitiveContains(searchText))
        }
    }
    
    var cartCount: Int {
        cart.items.reduce(0) { $0 + $1.qty }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                HStack(spacing: 12) {
                    Image(systemName: "cup.and.saucer.fill")
                        .font(.title2)
                        .foregroundColor(.white)
                    
                    Text("Tim Hortons")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding()
                .background(Color.red)
                
                Picker("Category", selection: $selectedCategory) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }
                .pickerStyle(.segmented)
                .padding([.horizontal, .top])
                
                ScrollView {
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {
                        ForEach(filteredCoffees) { coffee in
                            CoffeeCardView(coffee: coffee)
                                .environmentObject(cart)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Coffee Menu")
            .searchable(text: $searchText)
            .toolbar {
                NavigationLink {
                    CheckoutView()
                        .environmentObject(cart)
                } label: {
                  ZStack(alignment: .topTrailing) {
                  Image(systemName: "cart.fill")
                 .font(.title2)
                      
                    if cartCount > 0 {
                     Text("\(cartCount)")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(5)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 10, y: -10)

      }
     }
   }
 }
            
            .task {
                seedCoffeeDataIfNeeded()
            }
        }
    }
    
    // Seeds sample items only once
    private func seedCoffeeDataIfNeeded() {
        guard coffees.isEmpty else { return }
        
        let samples = CoffeeSeedData.samples()
        for coffee in samples {
            context.insert(coffee)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Coffee.self, CartItem.self], inMemory: true)
}
