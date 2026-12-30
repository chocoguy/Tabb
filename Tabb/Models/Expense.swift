//
//  Expense.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//

import Foundation
import SwiftData

@Model
final class Expense {
    //Indexing
    #Index<Expense>([\.expenseDate])
    
    var localExpenseId: UUID?
    var creditCard: CreditCard?
    var expenseCategory: ExpenseCategory?
    var spentOn: String?
    var amountSpent: Decimal?
    var amountGained: Decimal?
    var expenseDate: Date?
    var created: Date?
    var modified: Date?
    
    init() {}
}
