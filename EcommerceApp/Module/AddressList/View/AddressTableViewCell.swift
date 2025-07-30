//
//  AddressTableViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 18/07/25.
//

import UIKit

class AddressTableViewCell: UITableViewCell {

    @IBOutlet weak var btnDelete: UIButton!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var lblFirstName: UILabel!
    @IBOutlet weak var lblLastName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblMobileNo: UILabel!
    @IBOutlet weak var lblAge: UILabel!
    @IBOutlet weak var lblState: UILabel!
    @IBOutlet weak var lblCity: UILabel!
    @IBOutlet weak var lblAddress1: UILabel!
    @IBOutlet weak var lblAddress2: UILabel!
    @IBOutlet weak var lblPincode: UILabel!
    
    var btnEditClicked: (() -> Void)?
    var btnDeleteClicked: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureCellForAddress(address: AddressModel) {
        self.lblFirstName.text = "\(address.strFirstName)"
        self.lblLastName.text = "\(address.strLastName)"
        self.lblEmail.text = "\(address.strEmail)"
        self.lblAge.text = "\(address.intAge)"
        self.lblMobileNo.text = "\(address.intMobile)"
        self.lblState.text = "\(address.strState)"
        self.lblCity.text = "\(address.strCity)"
        self.lblAddress1.text = "\(address.strAddress1)"
        self.lblAddress2.text = "\(address.strAddress2)"
        self.lblPincode.text = "\(address.intPincode)"
    }
    @IBAction func btnEditClick(_ sender: Any) {
        btnEditClicked?()
    }
    @IBAction func btnDeleteClick(_ sender: Any) {
        btnDeleteClicked?()
    }
}
