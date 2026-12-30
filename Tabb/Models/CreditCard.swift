//
//  CreditCard.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/26/26.
//

import Foundation
import SwiftData

@Model
final class CreditCard {
    var localCreditCardId: UUID?
    var name: String?
    var issuer: String?
    var network: String?
    var foreignTransactionFee: Bool?
    var desc: String?
    var colorHex: String?
    var created: Date?
    var modified: Date?
    

    @Relationship(deleteRule: .nullify, inverse: \CardRewardRate.creditCard)
    var rewardRates: [CardRewardRate]?
    
    @Relationship(deleteRule: .nullify, inverse: \Expense.creditCard)
    var expenses: [Expense]?
    
    init() {}
}

