//
//  ViewController.swift
//  BarakaiOS
//
//  Created by Ravi Vaishnav on 29/08/25.
//

import UIKit
import RxSwift
import RxCocoa

final class ViewController: UIViewController {
    
    private var collectionView: UICollectionView!
    private let viewModel = DashboardViewModel()
    private let disposeBag = DisposeBag()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Portfolio"
        view.backgroundColor = .systemBackground
        setupCollectionView()
        bindViewModel()
        viewModel.loadDashboard()
    }
    
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .systemGroupedBackground
        collectionView.register(BalanceCell.self, forCellWithReuseIdentifier: BalanceCell.reuseId)
        collectionView.register(PositionCell.self, forCellWithReuseIdentifier: PositionCell.reuseId)
        collectionView.dataSource = self
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func bindViewModel() {
        Observable.combineLatest(viewModel.balance, viewModel.positions)
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] _, _ in
                guard let self = self else { return }
                self.collectionView.reloadData()
            })
            .disposed(by: disposeBag)
    }
    
    
    private func createLayout() -> UICollectionViewCompositionalLayout {
        return UICollectionViewCompositionalLayout { sectionIndex, _ in
            switch sectionIndex {
            case 0:
                return self.createBalanceSectionLayout()
            case 1:
                return self.createPositionsSectionLayout()
            default:
                return nil
            }
        }
    }
    
    private func createBalanceSectionLayout() -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(
            layoutSize: .init(widthDimension: .fractionalWidth(1.0),
                              heightDimension: .fractionalHeight(1.0))
        )
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: .init(widthDimension: .fractionalWidth(1.0),
                              heightDimension: .absolute(160)),
            subitems: [item]
        )
        return NSCollectionLayoutSection(group: group)
    }
    
    private func createPositionsSectionLayout() -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(
            layoutSize: .init(widthDimension: .fractionalWidth(1.0),
                              heightDimension: .fractionalHeight(1.0))
        )
        let group = NSCollectionLayoutGroup.vertical(
            layoutSize: .init(widthDimension: .fractionalWidth(1.0),
                              heightDimension: .absolute(120)),
            subitems: [item]
        )
        group.contentInsets = .init(top: 4, leading: 8, bottom: 4, trailing: 8)
        return NSCollectionLayoutSection(group: group)
    }
}


extension ViewController: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int { 2 }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch section {
        case 0: return viewModel.balance.value == nil ? 0 : 1
        case 1: return viewModel.positions.value.count
        default: return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch indexPath.section {
        case 0:
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: BalanceCell.reuseId, for: indexPath) as? BalanceCell else {
                    fatalError("Failed to dequeue BalanceCell")
            }
            if let balance = viewModel.balance.value {
                cell.configure(with: balance)
            }
            return cell
        case 1:
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: PositionCell.reuseId, for: indexPath) as? PositionCell else {
                    fatalError("Failed to dequeue PositionCell")
            }
            cell.configure(with: viewModel.positions.value[indexPath.item])
            return cell
        default:
            fatalError("Invalid section")
        }
    }
}

