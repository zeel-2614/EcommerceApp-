//
//  CartViewController+UITableViewDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 17/07/25.
//

import Foundation
import UIKit

extension CartViewController: UITableViewDelegate {
    
}

extension CartViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return app.arrCart.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        cell.objproduct = app.arrCart[indexPath.row]
        cell.ConfigureCellCart(product: app.arrCart[indexPath.row])
        
        cell.onDeleteClicked = {
            app.arrCart.remove(at: indexPath.row)
            self.updateEmtyCart()
            self.tblCart.reloadData()
            self.calculateTotal()
        }
        
        cell.onAddUpdateQty = {
            self.calculateTotal()
        }
        return cell
    }
}
