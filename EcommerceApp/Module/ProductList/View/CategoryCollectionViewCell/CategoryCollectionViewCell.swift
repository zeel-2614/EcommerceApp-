//
//  CategoryCollectionViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 19/07/25.
//

import UIKit

class CategoryCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        mainView.applyBorderStyle()
    }

}
