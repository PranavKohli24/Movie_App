//
//  MovieCell.swift
//  Practice
//
//  Created by Pranav Kohli on 06/03/26.
//

import UIKit

class MovieCell: UICollectionViewCell {
    
    let label = UILabel()
    let imageview = UIImageView()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(label)
        contentView.addSubview(imageview)
        label.translatesAutoresizingMaskIntoConstraints = false
        imageview.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.backgroundColor = .systemGray2
        
        contentView.layer.cornerRadius = 10
        
        NSLayoutConstraint.activate([
            imageview.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageview.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            imageview.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageview.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: imageview.bottomAnchor, constant: 8),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
        
        label.textAlignment = .center
        
        
        
        
        
        
    }
    
    required init?(coder:NSCoder){
        fatalError("")
    }
}
