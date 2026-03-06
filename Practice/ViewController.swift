//
//  ViewController.swift
//  Practice
//
//  Created by Pranav Kohli on 06/03/26.
//

import UIKit


struct Movie:Decodable{
    let id:String
    let title:String
    let image:String
    let description:String
    let director:String
    let producer:String
    let people:[String]
    
}

class ViewController: UIViewController {

    var movies:[Movie] = []
    
    let flowlayout = UICollectionViewFlowLayout()
    lazy var collectionview = UICollectionView(frame: .zero, collectionViewLayout: flowlayout)
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        title = "Movies"
        
        view.backgroundColor = .systemRed
        
        view.addSubview(collectionview)
        collectionview.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            collectionview.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionview.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            collectionview.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionview.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        
        
        collectionview.delegate = self
        collectionview.dataSource = self
        
        collectionview.register(MovieCell.self, forCellWithReuseIdentifier: "cell")
        fetchMovies()
        
    }
    
    
    
    
    
    func fetchMovies(){
        guard let url = URL(string: "https://ghibliapi.vercel.app/films/") else {return}
        
        URLSession.shared.dataTask(with: url){
            data,_,_ in
            guard let data else {return}
            
            do{
                let movie = try JSONDecoder().decode([Movie].self, from: data)
                
                DispatchQueue.main.async {
                    self.movies = movie
                    
                    self.collectionview.reloadData()
                }
                
            }catch{
                
            }
        }.resume()
    }
    


}


extension ViewController:UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return movies.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! MovieCell
        
        let movie = movies[indexPath.row]
        
        cell.label.text = movie.title
        
        if let movie_url = URL(string: movie.image){
            URLSession.shared.dataTask(with: movie_url){
                data,_,_ in
                guard let data else {return}
                
                DispatchQueue.main.async {
                    cell.imageview.image = UIImage(data: data)
                }
                
                
            }.resume()
            
            
        }
        
        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 170, height: 200)
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 15, left: 10, bottom: 10, right: 10)
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let detailVC = DetailViewController()
        let movie = movies[indexPath.row]
        
        detailVC.movieTitle = movie.title
        detailVC.peopleUrls = movie.people
        detailVC.desc = movie.description
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    
    
}
