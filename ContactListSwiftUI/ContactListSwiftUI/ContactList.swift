//
//  ContactList.swift
//  ContactListSwiftUI
//
//  Created by Таня Кожевникова on 19.08.2025.
//

import SwiftUI

struct ContactList: View {
    
    let contacts: [Person]
    
    var body: some View {
        NavigationView {
            List(contacts) { person in
                NavigationLink(destination: ContactsDetails(person: person)) {
                    Text(person.fullName)
                }
            }
            .navigationBarTitle("Contact List")
        }
    }
}

#Preview {
    ContactList(contacts: Person.getContactList())
}
