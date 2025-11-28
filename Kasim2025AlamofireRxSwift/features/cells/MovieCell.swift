//
//  MovieCell.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit
import Kingfisher

class MovieCell: UICollectionViewCell {

    @IBOutlet weak var movieLabel: UILabel!
    @IBOutlet weak var movieImageView: UIImageView!
    
    func configure(model : MovieUIModel) {
        movieLabel.text = model.title
        
        movieImageView.kf.setImage(with: model.imageUri)
        
    }

}
