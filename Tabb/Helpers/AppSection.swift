//
//  AppSection.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//

import SwiftUI

enum AppSection: String, CaseIterable, Identifiable {
    case expenses
    case cards
    case stats
    case settings
    
    var id: AppSection { self }
    
    var title: String {
        switch self {
        case .expenses: "Expenses"
        case .cards: "Cards"
        case .stats: "Stats"
        case .settings: "Settings"
        }
    }
    
    
    var systemImage: String {
        switch self {
        case .expenses: "dollarsign.circle"
        case .cards: "creditcard"
        case .stats: "chart.bar"
        case .settings: "gearshape"
        }
    }
    
    
    @ViewBuilder
    var destination: some View {
        switch self {
        case .expenses: ExpensesForm()
        case .cards: CardsForm()
        case .stats: StatsForm()
        case .settings: SettingsForm()
        }
    }
    
    
}
