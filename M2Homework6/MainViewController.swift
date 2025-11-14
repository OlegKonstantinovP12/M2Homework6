//
//  ViewController.swift
//  M2Homework6-1
//
//  Created by Oleg Konstantinov on 14.11.2025.
//

import UIKit

class MainViewController: UIViewController {
    
    private var movieModel = MovieCategory.moviesMock()
    
    private lazy var movieTableView: UITableView = {
        $0.dataSource = self
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        $0.rowHeight = 60
        $0.delegate = self
        return $0
    }(UITableView(frame: view.frame, style: .insetGrouped))

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(movieTableView)
    }
}
//MARK: - UITableViewDataSource
extension MainViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        movieModel.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movieModel[section].review.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = movieTableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let content = movieModel[indexPath.section].review
        var config = cell.defaultContentConfiguration()
        
        config.text = content[indexPath.row].name
        config.image = UIImage(named: content[indexPath.row].poster)
        config.secondaryText = content[indexPath.row].originalName
        
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
        movieModel[section].footer
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        movieModel[section].header
    }
}

//MARK: - UITableViewDelegate
extension MainViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        tableView.deselectRow(at: indexPath, animated: true)
        
        let vc = DetailsViewController()
        vc.item = movieModel[indexPath.section].review[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            movieModel[indexPath.section].review.remove(at: indexPath.row)
            movieTableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}

