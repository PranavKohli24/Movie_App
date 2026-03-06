//
//  ActorCell.swift
//  Practice
//
//  Created by Pranav Kohli on 06/03/26.
//

import UIKit

class ActorCell: UICollectionViewCell {
    
    let label = UILabel()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(label)
        contentView.backgroundColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
        
//        label.backgroundColor = .systemPink
        
    }
    
    required init?(coder:NSCoder){
        fatalError("")
    }
}
