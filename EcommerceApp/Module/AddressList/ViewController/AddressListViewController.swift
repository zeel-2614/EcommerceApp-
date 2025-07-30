//
//  AddressListViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 18/07/25.
//

import UIKit

class AddressListViewController: UIViewController {

    @IBOutlet weak var tblAddress: UITableView!
    @IBOutlet weak var btnAddNewAddress: UIButton!
    @IBOutlet weak var lblEmptyAddress: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        btnAddNewAddress.applyBorderStyle()
        
        self.title = "Address List"
        tblAddress.register(UINib(nibName: "AddressTableViewCell", bundle: nil), forCellReuseIdentifier: "AddressTableViewCell")
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        updateEmptyAddressView()
        tblAddress.reloadData()
    }
    
    func didAddNewAddress(_ address: AddressModel) {
        arrAddressList.append(address)
        tblAddress.reloadData()
    }
    
    func updateEmptyAddressView() {
        if arrAddressList.isEmpty {
            lblEmptyAddress.isHidden = false
        } else {
            lblEmptyAddress.isHidden = true
        }
    }
    
    @IBAction func btnAddNewAddressClick(_ sender: Any) {
        self.openAddressViewController()
    }
}

var arrAddressList: [AddressModel] = []
