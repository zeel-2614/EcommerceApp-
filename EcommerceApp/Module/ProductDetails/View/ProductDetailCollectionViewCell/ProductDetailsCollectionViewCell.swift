//
//  ProductDetailsCollectionViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 19/07/25.
//

import UIKit

class ProductDetailsCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imgView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configure(ImageName:String)
    {
        imgView.image = UIImage(named: ImageName)
    }

}
