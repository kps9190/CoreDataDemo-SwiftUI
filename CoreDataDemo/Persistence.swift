//
//  Persistence.swift
//  CoreDataDemo
//
//  Created by ming on 11/29/26.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "Products")
        container.loadPersistentStores{ (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("데이터 저장소를 \(error)의 사유로 인해 불러오지 못 했습니다")
            }
        }
    }
}
