//
//  wishModel.swift
//  whishlist
//
//  Created by Rimsha on 07/01/2026.
//

import Foundation
import SwiftData

@Model
class Wish{
    var title: String
    
    init(title : String){
        self.title = title
    }
}
