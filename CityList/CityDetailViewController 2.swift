//
//  CityDetailViewController.swift
//  CityList
//
//  Created by user285473 on 12/7/25.
//

import UIKit

class CityDetailViewController: UIViewController {

    @IBOutlet weak var cityLabel: UILabel!

    var city: City?   // this matches the City struct

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        if let city = city {
            title = city.name
            cityLabel.text = city.name
        } else {
            cityLabel.text = "No city selected"
        }
    }
}

