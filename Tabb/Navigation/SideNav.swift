//
//  SideNav.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//


import SwiftUI

struct SideNav: View {

    @State private var selection: AppSection? = .expenses

    var body: some View {
        NavigationSplitView {
            List(AppSection.allCases, selection: $selection) { section in
                Label(section.title, systemImage: section.systemImage)
            }
            .navigationTitle("AniTrak")
        } detail: {
            if let selection {
                selection.destination
            } else {
                ContentUnavailableView(
                    "Select a form",
                    systemImage: "sidebar.left",
                    description: Text("Choose a form from the sidebar.")
                )
            }
        }
    }
}
