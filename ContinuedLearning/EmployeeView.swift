//
//  EmployeeView.swift
//  ContinuedLearning
//
//  Created by Hamza Wahab on 04/09/2025.
//

import SwiftUI

struct EmployeeView: View {
    let entity: EmployeeEntity
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Name: \(entity.name ?? "")")
                .bold()
            Text("Age: \(entity.age)")
            Text("Date Joined: \(entity.dateJoined ?? Date())")
            HStack{
                Text("Business: ")
                    .bold()
                Text(entity.business?.name ?? "")
            }
            HStack{
                Text("Department: ")
                    .bold()
                Text(entity.department?.name ?? "")
            }
        }
        .padding()
        .frame(maxWidth: 300, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 10.0)
                .fill(Color.green.opacity(0.5))
        )
    }
}

//#Preview {
//    EmployeeView()
//}
