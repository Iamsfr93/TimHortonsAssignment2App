//
//  CartManager.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI
import SwiftData
import Combine


class CartManager: ObservableObject {
   //  stores all items added
    @Published var items : [CartItem] = []
    
    // add item to cart
    func addItem(_ coffee:Coffee){
        if let index = items.firstIndex(where: { $0.coffee.id == coffee.id }) {
            items[index].qty += 1
        } else {
            items.append(CartItem(coffee: coffee, qty: 1))
        }
} //end of add func
    
    
    // removing items from cart
    func removeItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    } // remove func ends here
        
    
    // update qty
    func updateQty(for item:CartItem, qty : Int) {
        
        if let index = items.firstIndex(where: { $0.id == item.id}) {
            items[index].qty = qty
            
        }
    } // end of qty
    
    //func for clear the cart
    func clear(){
        items.removeAll()
    }
    
    //calculate
    var total: Double {
        items.reduce(0) {
            $0 + ($1.coffee.price * Double($1.qty))
        }
    } // end of calculation
    
} // end of cartmanager
