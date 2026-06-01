//
//  Coffee.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import Foundation
import SwiftData

@Model
class Coffee {
    var id = UUID()
    var name: String
    var coffeeDescription: String
    var price: Double
    var image: String
    var category: String
   
    
    //initializtion
    init(name: String,
         coffeeDescription: String,
         price: Double,
         image: String,
         category: String )
    
    {
        self.id = UUID()
        self.name = name
        self.coffeeDescription = coffeeDescription
        self.price = price
        self.image = image
        self.category = category
    } // end of inti
} // end of class
