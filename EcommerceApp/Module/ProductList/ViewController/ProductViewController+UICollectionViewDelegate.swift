//
//  ProductViewController+UICollectionViewDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 19/07/25.
//

import Foundation
import UIKit

extension ProductViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrForCategory.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCollectionViewCell", for: indexPath) as! CategoryCollectionViewCell
        
        let currentCategory = arrForCategory[indexPath.item]
        cell.lblTitle.text = currentCategory.categoryDisplayName
        
        cell.mainView.backgroundColor = indexSelectedCategory == currentCategory.categoryId ? .colorRegisterBackground : .colorAppBackground
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 128, height: 50)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        indexSelectedCategory = arrForCategory[indexPath.item].categoryId
        collectionView.reloadData()
        if indexSelectedCategory == 0 {
                // If 0 means 'All Categories'
                arrMainArray = arrProduct
            } else {
                // Filter by selected category ID
                arrMainArray = arrProduct.filter { $0.categoryId == indexSelectedCategory }
            }
        tblProduct.reloadData()
    }
}
