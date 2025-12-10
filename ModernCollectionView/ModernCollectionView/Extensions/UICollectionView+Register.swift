//
//  UICollectionView+Register.swift
//  ModernCollectionView
//
//  Created by 孙世伟 on 2025/12/10.
//

import UIKit

extension UICollectionView {
    
    func register<T: UICollectionViewCell>(_ cellClass: T.Type) {
        register(cellClass, forCellWithReuseIdentifier: String(describing: cellClass))
    }
    
    func dequeueReusableCell<T: UICollectionViewCell>(
        for indexPath: IndexPath,
        cellType: T.Type = T.self
    ) -> T {
        let identifier = String(describing: cellType)
        return dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! T
    }
}
