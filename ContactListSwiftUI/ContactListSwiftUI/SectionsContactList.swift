//
//  MoreInfo.swift
//  ContactListSwiftUI
//
//  Created by Таня Кожевникова on 19.08.2025.
//

import SwiftUI

struct SectionsContactList: View {
    
    let contacts: [Person]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(contacts) { contact in
                    Section(header: Text(contact.fullName)) {
                        RowView(
                            image: SystemImages.phone.rawValue,
                            contact: contact.phoneNumber
                        )
                        RowView(
                            image: SystemImages.email.rawValue,
                            contact: contact.email
                        )
                    }
                }
                .textCase(.none)
            }
            .navigationTitle("Contact List")
        }
    }
}

#Preview {
    SectionsContactList(contacts: Person.getContactList())
}
