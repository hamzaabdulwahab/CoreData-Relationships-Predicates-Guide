//
//  DepartmentView.swift
//  ContinuedLearning
//
//  Created by Hamza Wahab on 04/09/2025.
//


import SwiftUI

struct DepartmentView: View {
    let entity: DepartmentEntity
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Name: \(entity.name ?? "")")
                .bold()
            if let businesess = entity.businesess?.allObjects as? [BusinessEntity] {
                Text("Businesess")
                    .bold()
                ForEach(businesess) { business in
                    Text(business.name ?? "")
                }
            }
            if let employees = entity.employees?.allObjects as? [EmployeeEntity] {
                Text("Employees")
                    .bold()
                ForEach(employees) { employee in
                    Text(employee.name ?? "")
                }
            }
        }
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 10.0)
                .fill(Color.red.opacity(0.5))
        )
    }
}
