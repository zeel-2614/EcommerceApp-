//
//  ProductReviewTableViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 26/07/25.
//

import UIKit

class ProductReviewTableViewCell: UITableViewCell {
    
    @IBOutlet weak var imgview: UIImageView!
    @IBOutlet weak var lblComments: UILabel!
    @IBOutlet weak var lblReviewPoint: UILabel!
    @IBOutlet weak var Stackstars: UIStackView!
    @IBOutlet weak var lblTimeStamp: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var Stackview: UIStackView!
    override func awakeFromNib() {
        super.awakeFromNib()
        imgview.layer.cornerRadius = imgview.frame.size.width / 2
        imgview.clipsToBounds = true
        imgview.layer.borderWidth = 1
        imgview.layer.borderColor = UIColor.lightGray.cgColor
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    func configreviewcell(reviewmodel: ReviewModel) {
        lblName.text = reviewmodel.name
        lblComments.text = reviewmodel.comments
        lblReviewPoint.text = "\(reviewmodel.reviewpoint)"
        imgview.image = UIImage(named: reviewmodel.imageName)
        lblTimeStamp.text = "\(reviewmodel.timestamp.timeAgoDisplay())"
        fillStars(for: reviewmodel.reviewpoint, in: Stackstars)
    }
    
    func fillStars(for rating: Int, in stackView: UIStackView) {
        for (index, view) in stackView.arrangedSubviews.enumerated() {
            if let imageView = view as? UIImageView {
                if index < rating {
                    imageView.image = UIImage(systemName: "star.fill") // Filled star
                    imageView.tintColor = .systemYellow
                } else {
                    imageView.image = UIImage(systemName: "star") // Empty star
                    imageView.tintColor = .systemGray
                }
            }
        }
    }
}
