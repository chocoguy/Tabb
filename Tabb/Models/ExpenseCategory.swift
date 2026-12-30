//
//  ExpenseCategory.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//


import Foundation
import SwiftData


@Model
final class ExpenseCategory {
    var localExpenseCategoryId: UUID?
    var name: String?
    var sfIcon: String?
    var colorHex: String?
    var created: Date?
    var modified: Date?
    

    @Relationship(deleteRule: .nullify, inverse: \CardRewardRate.expenseCategory)
    var rewardRates: [CardRewardRate]?
    
    @Relationship(deleteRule: .nullify, inverse: \Expense.expenseCategory)
    var expenses: [Expense]?
    
    init() {}
}
