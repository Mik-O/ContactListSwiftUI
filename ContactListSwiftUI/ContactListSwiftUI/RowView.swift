//
//  RowView.swift
//  ContactListSwiftUI
//
//  Created by Таня Кожевникова on 20.08.2025.
//

import SwiftUI

struct RowView: View {
    
    let image: String
    let contact: String
    
    var body: some View {
        HStack {
            Image(systemName: image)
                .foregroundColor(.blue)
            Text(contact)
        }
    }
}

#Preview {
    RowView(image: SystemImages.email.rawValue, contact: Person.getContactList().first!.email)
}
