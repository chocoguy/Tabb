//
//  DTOs.swift
//  Tabb
//
//  Created by Edgar Zarco on 12/30/26.
//

import Foundation

struct SpendCategory: Decodable {
    let spendCategoryId: Int
    let name: String
    let icon: String?
    let iconSF: String?
}

struct Network: Decodable {
    let networkId: Int
    let name: String
    let picture: String?
    let icon: String?
    let iconSF: String?
}

struct Issuer: Decodable {
    let issuerId: Int
    let name: String
    let picture: String?
}

struct SpendRate: Decodable {
    let spendCategoryId: Int
    let name: String
    let icon: String?
    let iconSF: String?
}

struct PointRate: Decodable {
    let pointRateId: Int
    let creditCardKey: Int
    let pointMultiplier: Int
    let centsPerPoint: Double
    let effectiveCashback: Int
    let icon: String?
    let iconSF: String?
    let added: Date
    let edited: Date
    let isActive: Bool
    let spendCategory: SpendCategory
}

struct CashBackRate: Decodable {
    let cashbackRateId: Int
    let creditCardKey: Int
    let cashbackMultiplier: Int
    let icon: String?
    let iconSF: String?
    let added: Date
    let edited: Date
    let isActive: Bool
    let spendCategory: SpendCategory
}


struct CreditCardResponse: Decodable {
    let creditCardId: Int
    let name: String
    let picture: String?
    let colorHex: String
    let colorRgb: String?
    let advantage: String?
    let isPointCard: Bool
    let hasAnnualFee: Bool
    let hasFTF: Bool
    let addendum: String?
    let added: Date
    let edited: Date
    let isActive: Bool
    let network: Network
    let issuer: Issuer
}


typealias SpendRatesResponse = [SpendRate]
typealias PointRatesResponse = [PointRate]
typealias CashBackRatesResponse = [CashBackRate]
typealias CreditCardsResponse = [CreditCardResponse]
