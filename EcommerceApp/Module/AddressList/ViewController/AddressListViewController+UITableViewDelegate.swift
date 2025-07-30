//
//  AddressListViewController+UITableViewDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 18/07/25.
//

import Foundation
import UIKit

extension AddressListViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrAddressList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : AddressTableViewCell = tableView.dequeueReusableCell(withIdentifier: "AddressTableViewCell", for: indexPath) as! AddressTableViewCell
        
        cell.configureCellForAddress(address: arrAddressList[indexPath.row])
        cell.btnEditClicked = {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let secondVC = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as? AddAddressViewController {
                secondVC.objAddress = arrAddressList[indexPath.row]
                self.navigationController?.pushViewController(secondVC, animated: true)
            }
        }
        
        cell.btnDeleteClicked = {
            arrAddressList.remove(at: indexPath.row)
            self.updateEmptyAddressView() 
            self.tblAddress.reloadData()
        }
        return cell
    }
    func openAddressViewController(objAddress: AddressModel? = nil) {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "AddAddressViewController") as? AddAddressViewController {
            secondVC.objAddress = objAddress
            self.navigationController?.pushViewController(secondVC, animated: true)
        }
    }
}
