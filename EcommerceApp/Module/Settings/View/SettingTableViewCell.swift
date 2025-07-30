//
//  SettingTableViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 11/07/25.
//

import UIKit

class SettingTableViewCell: UITableViewCell {

    
    @IBOutlet weak var switchOnOff: UISwitch!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblSetting: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func ConfigureCell(product: SettingModel) {
        lblSetting.text = product.strTitle
        imgView.image = UIImage(systemName: product.strImage)
        switchOnOff.isHidden = product.intTag != 8
    }
    
    @IBAction func switcchValueChange(_ sender: Any) {
    }
}
