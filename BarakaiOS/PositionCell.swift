//
//  PositionCell.swift
//  BarakaiOS
//
//  Created by Ravi Vaishnav on 31/08/25.
//

import UIKit

final class PositionCell: UICollectionViewCell {
    
    static let reuseId = "PositionCell"
    
    
    private let tickerLabel = UILabel()
    private let companyLabel = UILabel()
    private let priceLabel = UILabel()
    private let pnlLabel = UILabel()
    private let costLabel = UILabel()
    private let marketValueLabel = UILabel()
    
    private enum Constants {
        static let padding: CGFloat = 12
        static let spacing: CGFloat = 6
        static let cornerRadius: CGFloat = 12
        static let borderWidth: CGFloat = 0.5
    }
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    
    private func setupUI() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = Constants.cornerRadius
        contentView.layer.borderWidth = Constants.borderWidth
        contentView.layer.borderColor = UIColor.lightGray.cgColor
        
        configureLabels()
        setupStackViews()
    }
    
    private func configureLabels() {
        tickerLabel.font = .boldSystemFont(ofSize: 18)
        
        companyLabel.font = .systemFont(ofSize: 14)
        companyLabel.textColor = .secondaryLabel
        companyLabel.numberOfLines = 2
        
        priceLabel.font = .systemFont(ofSize: 14)
        pnlLabel.font = .systemFont(ofSize: 14)
        costLabel.font = .systemFont(ofSize: 12)
        marketValueLabel.font = .boldSystemFont(ofSize: 14)
    }
    
    private func setupStackViews() {
        let topStack = UIStackView(arrangedSubviews: [tickerLabel, pnlLabel])
        topStack.axis = .horizontal
        topStack.distribution = .equalSpacing
        
        let middleStack = UIStackView(arrangedSubviews: [priceLabel, costLabel])
        middleStack.axis = .horizontal
        middleStack.distribution = .equalSpacing
        
        let bottomStack = UIStackView(arrangedSubviews: [UIView(), marketValueLabel])
        bottomStack.axis = .horizontal
        bottomStack.distribution = .equalSpacing
        
        let mainStack = UIStackView(arrangedSubviews: [topStack, middleStack, companyLabel, bottomStack])
        mainStack.axis = .vertical
        mainStack.spacing = Constants.spacing
        
        contentView.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.padding),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.padding),
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.padding),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.padding+10)
        ])
    }
    
    
    func configure(with position: Position) {
        tickerLabel.text = position.instrument.ticker
        companyLabel.text = "\(position.instrument.name)\n\(position.instrument.exchange)"
        priceLabel.text = formatCurrency(position.instrument.lastTradedPrice, currency: position.instrument.currency)
        pnlLabel.text = formatPnL(position.pnl, percentage: position.pnlPercentage)
        pnlLabel.textColor = position.pnl >= 0 ? .systemGreen : .systemRed
        costLabel.text = "\(position.quantity) x \(formatCurrency(position.averagePrice, currency: position.instrument.currency)) = \(formatCurrency(position.cost, currency: position.instrument.currency))"
        marketValueLabel.text = formatCurrency(position.marketValue, currency: position.instrument.currency)
    }
    
    
    private func formatCurrency(_ value: Double, currency: String) -> String {
        return String(format: "\(currency) %.2f", value)
    }
    
    private func formatPnL(_ pnl: Double, percentage: Double) -> String {
        return String(format: "%.2f (%.2f%%)", pnl, percentage)
    }
}

