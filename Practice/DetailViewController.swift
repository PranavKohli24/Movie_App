//
//  DetailViewController.swift
//  Practice
//
//  Created by Pranav Kohli on 06/03/26.
//

import UIKit

struct Actor:Decodable{
    let id:String
    let name:String
    
}

class DetailViewController: UIViewController {

    var desc = ""
    var movieTitle = ""
    
    var peopleUrls:[String] = []

    let flowlayout = UICollectionViewFlowLayout()
    
    lazy var collectionview = UICollectionView(frame: .zero, collectionViewLayout: flowlayout)
    
    
    var actors:[Actor] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Details of \(movieTitle)"
        print(peopleUrls)
        
        view.addSubview(collectionview)

        view.backgroundColor = .gray
        
        collectionview.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionview.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionview.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            collectionview.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionview.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        collectionview.backgroundColor = .systemGray4
        
        
        
        collectionview.delegate = self
        collectionview.dataSource = self
        
        
        collectionview.register(DescCell.self, forCellWithReuseIdentifier: "desc_cell")
        collectionview.register(ActorCell.self, forCellWithReuseIdentifier: "actor_cell")
        
        
        fetchActors()
    }
    

   

    
    func fetchActors(){
        for people in peopleUrls{
            guard let url = URL(string: people) else{return}
            
            URLSession.shared.dataTask(with: url){
                data,_,_ in
                guard let data else {return}
                
                do{
                    let actor = try JSONDecoder().decode(Actor.self, from: data)
                    DispatchQueue.main.async {
                        self.actors.append(actor)
                        self.collectionview.reloadData()
                        
                    }
                }catch{
                    
                }
                
            }.resume()
        }
    }
    
    
    
}





extension DetailViewController:UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0{
            return 1
        }else{
            return actors.count
        }
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if indexPath.section == 0{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "desc_cell", for: indexPath) as! DescCell
//            cell.backgroundColor = .cyan
            cell.label.text = desc
            return cell
        }else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "actor_cell", for: indexPath) as! ActorCell
            cell.label.text = actors[indexPath.item].name
            return cell
        }
    }
    
    
    
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if indexPath.section == 0{
            return CGSize(width: view.bounds.width - 20, height: 200)
        }else{
            
            return CGSize(width: 180, height: 150)
        }
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 20
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
    }
    
    
    
}
