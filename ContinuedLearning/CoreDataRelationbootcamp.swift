//
//  CoreDataRelationbootcamp.swift
//  ContinuedLearning
//
//  Created by Hamza Wahab on 03/09/2025.
//

import SwiftUI
import CoreData

class CoreDataManager {
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    init(){
        container = NSPersistentContainer(name: "")
        container.loadPersistentStores { description, error in
            guard let error = error else {return}
            print("CANNOT LOAD DATA\(error.localizedDescription)")
        }
        context = container.viewContext
    }
    
    func save() {
        do {
           try context.save()
        } catch let error {
            print(error.localizedDescription)
        }
        
    }
}

class CoreDataRelationViewModel {
    
}
