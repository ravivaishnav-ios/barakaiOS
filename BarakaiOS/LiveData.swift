//
//  LiveData.swift
//  BarakaiOS
//
//  Created by Ravi Vaishnav on 31/08/25.
//

import Foundation
import RxSwift

final class LiveData {
    static let shared = LiveData()
    private let disposeBag = DisposeBag()
    
    func livePrices(for positions: [Position]) -> Observable<[Position]> {
        return Observable<Int>.interval(.seconds(1), scheduler: MainScheduler.instance)
            .map { _ in
                positions.map { position in
                    var updatedPosition = position
                    
                    let basePrice = position.instrument.lastTradedPrice
                    let fluctuationFactor = Double.random(in: 0.9...1.1)
                    let simulatedPrice = max(0, basePrice * fluctuationFactor)
                    
                    updatedPosition.instrument = position.instrument.withUpdatedPrice(simulatedPrice)
                    
                    updatedPosition.marketValue = updatedPosition.quantity * simulatedPrice
                    updatedPosition.pnl = updatedPosition.marketValue - updatedPosition.cost
                    updatedPosition.pnlPercentage = updatedPosition.cost != 0 ? (updatedPosition.pnl * 100) / updatedPosition.cost : 0
                    
                   
                    return updatedPosition
                }
            }
    }
}

extension Instrument {
    func withUpdatedPrice(_ price: Double) -> Instrument {
        return Instrument(
            ticker: self.ticker,
            name: self.name,
            exchange: self.exchange,
            currency: self.currency,
            lastTradedPrice: price
        )
    }
}

