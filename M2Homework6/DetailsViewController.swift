//
//  DetailsViewController.swift
//  M2Homework6-1
//
//  Created by Oleg Konstantinov on 14.11.2025.
//

import UIKit

class DetailsViewController: UIViewController {
    
    var item: Movie?
//    init(item: Movie) {
//        self.item = item
//        super.init(nibName: nil, bundle: nil)
//    }
    
    private lazy var movieTitle = setupLabel(text: item?.name, font: .boldSystemFont(ofSize: 20),alignment: .center)
    private lazy var originalNameMovie = setupLabel(text: item?.originalName, font: .systemFont(ofSize: 14), alignment: .center)
    private lazy var yearLabel = setupLabel(text: String(item?.year ?? 0), font: .systemFont(ofSize: 14), alignment: .center)
    private lazy var descriptionLabel = setupLabel(text: item?.description, lines: 0)
    
    private lazy var customView: UIView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.backgroundColor = .bgCustomView
        //Shadow
        $0.layer.cornerRadius = 20
        $0.layer.shadowColor = UIColor.black.cgColor
        $0.layer.shadowOpacity = 0.1
        $0.layer.shadowOffset = .zero
        $0.layer.shadowRadius = 10
        
        $0.addSubview(posterImageView)
        $0.addSubview(movieTitle)
        $0.addSubview(originalNameMovie)
        $0.addSubview(yearLabel)
        $0.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
                posterImageView.leadingAnchor.constraint(equalTo: $0.leadingAnchor, constant: 5),
                posterImageView.trailingAnchor.constraint(equalTo: $0.trailingAnchor, constant: -5),
                posterImageView.topAnchor.constraint(equalTo: $0.topAnchor, constant: 10),
                posterImageView.heightAnchor.constraint(equalTo: $0.widthAnchor, multiplier: 0.75),
                
                movieTitle.leadingAnchor.constraint(equalTo: $0.leadingAnchor, constant: 5),
                movieTitle.trailingAnchor.constraint(equalTo: $0.trailingAnchor, constant: -5),
                movieTitle.topAnchor.constraint(equalTo: posterImageView.bottomAnchor, constant: 20),
                
                originalNameMovie.leadingAnchor.constraint(equalTo: $0.leadingAnchor, constant: 5),
                originalNameMovie.trailingAnchor.constraint(equalTo: $0.trailingAnchor, constant: -5),
                originalNameMovie.topAnchor.constraint(equalTo: movieTitle.bottomAnchor, constant: 4),
                
                yearLabel.leadingAnchor.constraint(equalTo: $0.leadingAnchor, constant: 5),
                yearLabel.trailingAnchor.constraint(equalTo: $0.trailingAnchor, constant: -5),
                yearLabel.topAnchor.constraint(equalTo: originalNameMovie.bottomAnchor, constant: 4),
                
                descriptionLabel.leadingAnchor.constraint(equalTo: $0.leadingAnchor, constant: 10),
                descriptionLabel.trailingAnchor.constraint(equalTo: $0.trailingAnchor, constant: -5),
                descriptionLabel.topAnchor.constraint(equalTo: yearLabel.bottomAnchor, constant: 20),
                descriptionLabel.bottomAnchor.constraint(equalTo: $0.bottomAnchor, constant: -10)
            ])
        return $0
    }(UIView())
    
    private lazy var posterImageView: UIImageView = {
        guard let item = self.item else { return $0 }
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.image = UIImage(named: item.poster)
        $0.contentMode = .scaleAspectFit
        $0.layer.cornerRadius = 10
        return $0
    }(UIImageView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .bgRootView
        view.addSubview(customView)

        setupConstraints()
    }

    private func setupConstraints() {
        
        NSLayoutConstraint.activate([
            customView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            customView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            customView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20)
        ])
    }
    
    private func setupLabel(text: String?, font: UIFont = .systemFont(ofSize: 16), alignment: NSTextAlignment = .left, lines: Int = 1) -> UILabel {
        let label = UILabel()
        guard let text = text else {return label}
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = text
        label.font = font
        label.textAlignment = alignment
        label.numberOfLines = lines
        
        return label
    }
    deinit {
        print("deinit")
    }

//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
}
