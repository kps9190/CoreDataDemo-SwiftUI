//
//  CoreDataDemoApp.swift
//  CoreDataDemo
//
//  Created by ming on 11/29/26.
//

import SwiftUI
import CoreData

@main
struct CoreDataDemoApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
