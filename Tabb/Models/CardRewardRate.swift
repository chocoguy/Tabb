//
//  CardRewardRate.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//

import Foundation
import SwiftData

@Model
final class CardRewardRate {
    var localCardRewardRateId: UUID?
    var creditCard: CreditCard?
    var expenseCategory: ExpenseCategory?
    var percentBack: Decimal?
    var created: Date?
    var modified: Date?
    
    init() {}
}


