//
//  Untitled.swift
//  BarakaiOS
//
//  Created by ravi vaishnav on 31/08/25.
//

import UIKit

final class BalanceCell: UICollectionViewCell {
    static let reuseId = "BalanceCell"
    
    private let nameLabel = UILabel()
    private let languageButton = UIButton(type: .system)
    private let netValueLabel = UILabel()
    private let netValueTitleLabel = UILabel()
    private let pnlLabel = UILabel()
    private let pnlTitleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        contentView.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.15)
        contentView.layer.cornerRadius = 16
        
        // top bar
        nameLabel.font = .boldSystemFont(ofSize: 16)
        nameLabel.text = "John Doe"
        
        languageButton.setTitle("EN", for: .normal)
        languageButton.setTitleColor(.systemBlue, for: .normal)
        languageButton.titleLabel?.font = .boldSystemFont(ofSize: 14)
        
        let topBar = UIStackView(arrangedSubviews: [nameLabel, UIView(), languageButton])
        topBar.axis = .horizontal
        topBar.alignment = .center
        
        // net value
        netValueLabel.font = .boldSystemFont(ofSize: 28)
        netValueLabel.textColor = .label
        
        netValueTitleLabel.text = "Net Value"
        netValueTitleLabel.font = .systemFont(ofSize: 14)
        netValueTitleLabel.textColor = .secondaryLabel
        
        let netStack = UIStackView(arrangedSubviews: [netValueLabel, netValueTitleLabel])
        netStack.axis = .vertical
        netStack.alignment = .leading
        netStack.spacing = 2
        
        // pnl
        pnlLabel.font = .boldSystemFont(ofSize: 18)
        pnlLabel.textColor = .systemGreen
        
        pnlTitleLabel.text = "PnL (PnL %)"
        pnlTitleLabel.font = .systemFont(ofSize: 14)
        pnlTitleLabel.textColor = .secondaryLabel
        
        let pnlStack = UIStackView(arrangedSubviews: [pnlLabel, pnlTitleLabel])
        pnlStack.axis = .vertical
        pnlStack.alignment = .trailing
        pnlStack.spacing = 2
        
        // middle row
        let middleRow = UIStackView(arrangedSubviews: [netStack, pnlStack])
        middleRow.axis = .horizontal
        middleRow.distribution = .fillEqually
        
        // final stack
        let mainStack = UIStackView(arrangedSubviews: [topBar, middleRow])
        mainStack.axis = .vertical
        mainStack.spacing = 12
        
        contentView.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    func configure(with balance: Balance) {
        netValueLabel.text = String(format: "%.2f", balance.netValue)
        pnlLabel.text = String(format: "%.2f (%.2f%%)", balance.pnl, balance.pnlPercentage)
        pnlLabel.textColor = balance.pnl >= 0 ? .systemGreen : .systemRed
    }
}
