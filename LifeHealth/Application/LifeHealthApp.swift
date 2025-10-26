//
//  LifeHealthApp.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI
import netfox

@main
struct YourApp: App {
    private var injection = Injection()
    @StateObject private var coordinator: Coordinator
    
    init() {
        let injection = Injection()
        _coordinator = StateObject(wrappedValue: Coordinator(injection: injection))
        self.injection = injection
    }
    
    var body: some Scene {
        WindowGroup {
            CoordinatorView(injection: injection).colorScheme(.light)
                .environmentObject(coordinator)
                .onAppear {
                NFX.sharedInstance().start()
            }
        }
    }
}
