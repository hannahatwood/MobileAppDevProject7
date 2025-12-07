//
//  ViewController.swift
//  CityList
//
//  Created by user285473 on 12/7/25.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let cities: [City] = [
        City(name: "Auburn",      stateCode: "AL"),
        City(name: "Atlanta",     stateCode: "GA"),
        City(name: "Chicago",     stateCode: "IL"),
        City(name: "New York",    stateCode: "NY"),
        City(name: "Los Angeles", stateCode: "CA"),
        City(name: "Austin",      stateCode: "TX"),
        City(name: "Tucson",      stateCode: "AZ"),
        City(name: "Seattle",     stateCode: "WA"),
        City(name: "Miami",       stateCode: "FL"),
        City(name: "Denver",      stateCode: "CO")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Cities"

        tableView.dataSource = self
        tableView.delegate = self
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return cities.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "CityCell",
                                                 for: indexPath)

        let city = cities[indexPath.row]
        cell.textLabel?.text = city.name
        cell.detailTextLabel?.text = city.stateCode

        return cell
    }

    // MARK: - Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "ShowCityDetail",
           let detailVC = segue.destination as? CityDetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {

            detailVC.city = cities[indexPath.row]
        }
    }
}
