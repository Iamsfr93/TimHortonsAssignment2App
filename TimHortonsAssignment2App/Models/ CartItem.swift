//
//   CartItem.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import Foundation
import SwiftData

@Model
class CartItem{
    var id = UUID()
    var coffee : Coffee
    var qty : Int
    //Initialization
    init(id: UUID = UUID(), coffee: Coffee, qty: Int) {
        self.id = id
        self.coffee = coffee
        self.qty = qty
    } // end of iniit
}// end of class
