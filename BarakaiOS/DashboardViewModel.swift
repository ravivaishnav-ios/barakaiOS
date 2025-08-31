import Foundation
import RxSwift
import RxCocoa

final class DashboardViewModel {
    
    private let service: APIServiceProtocol
    private let disposeBag = DisposeBag()
    
    // Outputs
    let balance = BehaviorRelay<Balance?>(value: nil)
    let positions = BehaviorRelay<[Position]>(value: [])
    
    var didUpdate: (() -> Void)?
    
    init(service: APIServiceProtocol = APIService()) {
        self.service = service
    }
    
    func loadDashboard() {
        service.fetchDashboard { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let dashboard):
                    let portfolio = dashboard.portfolio
                    self?.positions.accept(portfolio.positions)
                    self?.balance.accept(portfolio.balance)
                    
                    // Subscribe to live updates
                    LiveData.shared.livePrices(for: portfolio.positions)
                        .subscribe(onNext: { updatedPositions in
                            self?.positions.accept(updatedPositions)
                            self?.recomputeBalance(from: updatedPositions)
                        })
                        .disposed(by: self!.disposeBag)
                    
                case .failure(let error):
                    print("API Error:", error)
                }
            }
        }
    }
    
    private func recomputeBalance(from positions: [Position]) {
           let netValue = positions.reduce(0) { $0 + $1.marketValue }
           let pnl = positions.reduce(0) { $0 + $1.pnl }
           let costSum = positions.reduce(0) { $0 + $1.cost }
           let pnlPercentage = costSum > 0 ? (pnl * 100) / costSum : 0
           balance.accept(Balance(netValue: netValue, pnl: pnl, pnlPercentage: pnlPercentage))
       }
}
