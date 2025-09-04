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
        container = NSPersistentContainer(name: "CoreDataContainer")
        container.loadPersistentStores { description, error in
            guard let error = error else {return}
            print("CANNOT LOAD DATA\(error.localizedDescription)")
        }
        context = container.viewContext
    }
    func save() {
        do {
           try context.save()
            print("Add Successfully")
        } catch let error {
            print(error.localizedDescription)
        }
        
    }
}

class CoreDataRelationViewModel: ObservableObject {
    let manager = CoreDataManager()
    
    @Published private(set) var businesess: [BusinessEntity] = []
    @Published private(set) var departments: [DepartmentEntity] = []
    @Published private(set) var employees: [EmployeeEntity] = []
    enum filterOptions: String, CaseIterable, Identifiable {
        case employee, business, department
        var id: String {rawValue}
    }
    
    init(){
        getBusinesess()
        getDepartments()
        getEmployees()
    }
    
    func getBusinesess(){
        let request = NSFetchRequest<BusinessEntity>(entityName: "BusinessEntity")
        do {
            try businesess = manager.context.fetch(request)
        } catch let error {
            print("Error Fetching: \(error.localizedDescription)")
        }
    }
    
    func getDepartments(){
        let request = NSFetchRequest<DepartmentEntity>(
            entityName: "DepartmentEntity"
        )
        do {
            try departments = manager.context.fetch(request)
        } catch let error {
            print("Error Fetching: \(error.localizedDescription)")
        }
    }
    
    func getEmployees(){
        let request = NSFetchRequest<EmployeeEntity>(
            entityName: "EmployeeEntity"
        )
        do {
            try employees = manager.context.fetch(request)
        } catch let error {
            print("Error Fetching: \(error.localizedDescription)")
        }
    }
    
    func perfromAction(selectedFilter: filterOptions){
        switch selectedFilter {
        case .employee:
            getEmployees(forBusiness: businesess[0])
        case .business: break
            //
        case .department: break
            //
        }
    }
        
func getEmployees(forBusiness business: BusinessEntity){
    let request = NSFetchRequest<EmployeeEntity>(
        entityName: "EmployeeEntity"
    )
    let filter = NSPredicate(format: "business == %@", business)
    request.predicate = filter
    do {
        try employees = manager.context.fetch(request)
    } catch let error {
        print("Error Fetching: \(error.localizedDescription)")
    }
}

    func addBusiness() {
        let newBusiness = BusinessEntity(context: manager.context)
        newBusiness.name = "Google"
        
        // add existing departments to the new business
     //   newBusiness.departments = [departments[0], departments[1]]
        
        // add existing employees to the new business
        //newBusiness.employees = []
        
        // add new business to the existing department
        //newBusiness.addToDepartments("")
        
        // add new business to the existing employee
      //  newBusiness.addToEmployees(employees[1])
        save()
    }
   
    /* func clearAllBusinesses() {
            let request = NSFetchRequest<NSFetchRequestResult>(entityName: "BusinessEntity")
            let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)
            
            do {
                try manager.container.persistentStoreCoordinator.execute(deleteRequest, with: manager.context)
                try manager.context.save()
                businesess.removeAll()
                print("All businesses deleted ✅")
            } catch {
                print("Error deleting: \(error.localizedDescription)")
            }
        }
    func clearAllDepartments() {
            let request = NSFetchRequest<NSFetchRequestResult>(entityName: "DepartmentEntity")
            let deleteRequest = NSBatchDeleteRequest(fetchRequest: request)
            
            do {
                try manager.container.persistentStoreCoordinator.execute(deleteRequest, with: manager.context)
                try manager.context.save()
                departments.removeAll()
                print("All departments deleted ✅")
            } catch {
                print("Error deleting: \(error.localizedDescription)")
            }
        }
     */
    
    func addDepartment(){
        let newDepartment = DepartmentEntity(context: manager.context)
        newDepartment.name = "Research"
        
        // add existing business to the new department
        newDepartment.businesess = [businesess[0], businesess[1], businesess[2]]
        
        // add existing employees to the new department
        newDepartment.employees  = [employees[1]]
        
        // add new department to the existing buisness
       // newDepartment.addToBusinesess("")
        
        // add new department to the existing employee
      //  newDepartment.addToEmployees("")
        save()
    }
    func addEmployee(){
        let newEmployee = EmployeeEntity(context: manager.context)
        newEmployee.age = 49
        newEmployee.dateJoined = Date()
        newEmployee.name = "Hassan Jabbar"
        
       // newEmployee.business = businesess[0]
        // newEmployee.department = departments[0]
        save()
    }
    
    func save(){
        businesess.removeAll()
        departments.removeAll()
        employees.removeAll()
        
        DispatchQueue.main.asyncAfter(deadline: .now() +
                                      1){
            self.manager.save()
            self.getBusinesess()
            self.getDepartments()
            self.getEmployees()
        }
        }
        
    }


struct CoreDataRelationbootcamp: View {
    @StateObject var vm: CoreDataRelationViewModel = CoreDataRelationViewModel()
    @State private var searchText: String = ""
    @State private var selectedFilter: CoreDataRelationViewModel.filterOptions = .business
    
    var body: some View {
        NavigationStack{
            ScrollView {
                VStack{
                    Button {
                       // vm.getEmployees(forBusiness: vm.businesess[0])
                        
                    } label: {
                        Text("Perform Action")
                            .frame(height: 55)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 10.0))
                    
                    ScrollView(.horizontal) {
                        HStack{
                            ForEach(vm.businesess){ business in
                                BusinessView(entity: business)
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                    
                    ScrollView(.horizontal) {
                        HStack{
                            ForEach(vm.departments){ department in
                                DepartmentView(entity: department)
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                    
                    ScrollView(.horizontal) {
                        HStack{
                            ForEach(vm.employees){ employee in
                                EmployeeView(entity: employee)
                            }
                        }
                    }
                    .scrollIndicators(.hidden)

                }
                .padding()
            }
            .navigationTitle("Relationships")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Text("Filter Options:")
                            .foregroundStyle(.gray)
                            .font(.headline)
                            Divider()
                        Label("Business", systemImage: "bag.circle.fill")
                            .contextMenu{
                                Picker(
                                    "Picker",
                                    selection: $selectedFilter) {
                                        ForEach(
                                            CoreDataRelationViewModel.filterOptions.allCases) { option in
                                                Text(option.rawValue)
                                            }
                                    }
                            }

                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundStyle(Color.primary)
                    }

                }
            }
        }
    }
    
    
}

#Preview {
    CoreDataRelationbootcamp()
}
