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
            Text(entity.name ?? "")
                .bold()
            
            Text(entity.business?.name ?? "")
                    .bold()
            Text(entity.department?.name ?? "")
                    .bold()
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
