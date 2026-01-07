//
//  whishlistApp.swift
//  whishlist
//
//  Created by Rimsha on 07/01/2026.
//

import SwiftUI
import SwiftData
@main
struct whishlistApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Wish.self)
        }
    }
}
