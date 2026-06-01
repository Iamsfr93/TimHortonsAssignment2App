//
//  CoffeeSeedData.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import Foundation

struct CoffeeSeedData {
    
    /// Provides  array of sample menu items for UI 
    static func samples() -> [Coffee] {
        [
            Coffee(
                name: "Tea",
                coffeeDescription: "Smooth and classic tea",
                price: 3.33,
                image: "Tea",
                category: "Hot"
                
            ),
            
            
            Coffee(
                name: "Coffee",
                coffeeDescription: "Smooth and classic hot coffee.",
                price: 5.33,
                image: "coffee",
                category: "Hot"
                
            ),
            
            
            
            Coffee(
                name: "French Venilla",
                coffeeDescription: "Sweet and creamy vanilla drink.",
                price: 4.99,
                image: "French Venilla",
                category: "Cold"
                
            ),
            
            
            
            Coffee(
                name: "Mocha Latte",
                coffeeDescription:  "Coffee with rich chocolate flavour.",
                price: 1.22,
                image: "Mocha",
                category: "Hot"
            ),
            
            
            Coffee(
                name: "Cold Brew",
                coffeeDescription: "Slow brewed coffee served cold.",
                price: 5.33,
                image: "Cold Brew",
                category: "Cold"
            ),
            
            
            
            Coffee(
                name: "Double Double",
                coffeeDescription: "Classic Tim Hortons favourite.",
                price: 2.59,
                image: "Double",
                category: "Cold"
            ) ]
    } // func ends here
}// struc ends here
