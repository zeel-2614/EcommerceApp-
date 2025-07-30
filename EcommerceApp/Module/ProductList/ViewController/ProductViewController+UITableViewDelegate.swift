//
//  ProductViewController+UITableViewDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import Foundation
import UIKit

extension ProductViewController: UITableViewDelegate {
    
}

extension ProductViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let product = arrMainArray[indexPath.row]
        let cell: ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell") as! ProductTableViewCell
        
        cell.objproduct = product
        cell.ConfigureCell(product: product)
        cell.btnDelete.isHidden = true
        cell.onShowAlert = {UIAlertController.showAlert(title: "Success",
                                                      message: "Product added to Cart",
                                                      viewController: self)}
        
        cell.onAddToCart = {
            self.updateCartBadge()
        }
        // Handle reload after un-favouriting in Wishlist mode
        cell.onToggleFavourite = {
            if self.objRedirect == .Wishlist {
                self.arrMainArray.removeAll(where: { $0.productId == product.productId })
                tableView.reloadData()
                self.updateEmptyWishlistUI()
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrMainArray.count
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        if let pvc = storyboard.instantiateViewController(withIdentifier: "ProductDetailsViewController") as? ProductDetailsViewController {
            pvc.objProduct = arrMainArray[indexPath.row]
            pvc.productTitle = arrMainArray[indexPath.row].strName
            pvc.productImg2 = arrMainArray[indexPath.row].strImage1
            pvc.productName = arrMainArray[indexPath.row].strName
            pvc.intPrice = "Price: \(String(arrMainArray[indexPath.row].doublePrice))"
            pvc.strCategory = "Category: \(String(arrMainArray[indexPath.row].strCategory))"
            pvc.strDescription = "Description: \(String(arrMainArray[indexPath.row].strDescription2))"
            
            self.navigationController?.pushViewController(pvc, animated: true)
        }
    }
}

extension ProductViewController: UITextFieldDelegate{
        
    func textFieldDidChangeSelection(_ textField: UITextField) {
        
        let searchText = textField.text ?? ""

        let selectedCategory = indexSelectedCategory
        arrMainArray = arrProduct.filter {
            product in let matchesCategory = (selectedCategory == 0) || (product.categoryId == selectedCategory)
            let matchesSearch = searchText.isEmpty || product.strName.lowercased().contains(searchText.lowercased())
            return matchesCategory && matchesSearch
        }
        lblEmptyWishlist.text = "No Product Found"
        lblEmptyWishlist.isHidden = !arrMainArray.isEmpty
        tblProduct.reloadData()
    }
}
