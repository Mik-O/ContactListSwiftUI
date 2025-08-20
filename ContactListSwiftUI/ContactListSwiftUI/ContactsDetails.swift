//
//  ContactsDetails.swift
//  ContactListSwiftUI
//
//  Created by Таня Кожевникова on 20.08.2025.
//

import SwiftUI

struct ContactsDetails: View {
    
    let person: Person
    
    var body: some View {
        Form {
            HStack {
                Spacer()
                Image(systemName: SystemImages.avatar.rawValue)
                    .resizable()
                    .frame(width: 100, height: 100)
                    .padding()
                Spacer()
            }
            
            RowView(image: SystemImages.phone.rawValue, contact: person.phoneNumber)
            RowView(image: SystemImages.email.rawValue, contact: person.email)
        }
        .navigationTitle(person.fullName)
    }
}

#Preview {
    ContactsDetails(person: Person.getContactList().first!)
}
