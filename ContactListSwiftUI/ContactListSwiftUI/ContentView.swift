//
//  ContentView.swift
//  ContactListSwiftUI
//
//  Created by Таня Кожевникова on 19.08.2025.
//

import SwiftUI

struct ContentView: View {
    
    private let contacts = Person.getContactList()
    
    var body: some View {
        TabView {
            ContactList(contacts: contacts)
                .tabItem {
                    Image(systemName: SystemImages.contacts.rawValue)
                    Text("Contacts")
                }
            
            SectionsContactList(contacts: contacts)
                .tabItem {
                    Image(systemName: SystemImages.phone.rawValue)
                    Text("Number")
                }
        }
    }
}

#Preview {
    ContentView()
}
