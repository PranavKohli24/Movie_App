//
//  DescCell.swift
//  Practice
//
//  Created by Pranav Kohli on 06/03/26.
//

import UIKit

class DescCell: UICollectionViewCell {
    
    let label =  UILabel()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(label)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.topAnchor.constraint(equalTo: contentView.topAnchor,constant: 20),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
        
        label.numberOfLines = 0
        label.textAlignment = .center
        label.backgroundColor = .white
        
        
        
    }
    
    
    required init?(coder:NSCoder){
        fatalError("")
    }
}
