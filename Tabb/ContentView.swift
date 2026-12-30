//
//  ContentView.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/25/26.
//

import SwiftUI

struct ContentView: View {
    
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var body: some View {
        if horizontalSizeClass == .regular {
            SideNav()
        } else {
            PhoneNav()
        }
    }
}

#Preview {
    ContentView()
}
