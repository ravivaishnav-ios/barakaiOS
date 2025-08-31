//
//  Model.swift
//  BarakaiOS
//
//  Created by ravi vaishnav on 30/08/25.
//


import Foundation

struct DashboardResponse: Codable {
    let portfolio: Portfolio
}
struct Portfolio: Codable {
    let balance: Balance?
    let positions: [Position]
}

struct Balance: Codable {
    let netValue: Double
    let pnl: Double
    let pnlPercentage: Double
}

struct Position: Codable {
    var instrument: Instrument
    var quantity: Double
    var averagePrice: Double
    var cost: Double
    var marketValue: Double
    var pnl: Double
    var pnlPercentage: Double
}


struct Instrument: Codable {
    let ticker: String
    let name: String
    let exchange: String
    let currency: String
    let lastTradedPrice: Double
}
