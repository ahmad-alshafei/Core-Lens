//
//  settingTableViewController.swift
//  CoreLens
//
//  Created by AhmadALshafei on 9/30/25.
//

import UIKit

class settingTableViewController: UITableViewController {

    @IBOutlet var tableView1: UITableView!
    
    var array = [String]()
    override func viewDidLoad() {
        super.viewDidLoad()

        array.append("Arabic")
        array.append("English")
        
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return array.count
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Language"
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = array[indexPath.row]
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedLanguage = array[indexPath.row]
        
        if selectedLanguage == "Arabic" {
            UserDefaults.standard.set(["ar"], forKey: "AppleLanguages")
        } else {
            UserDefaults.standard.set(["en"], forKey: "AppleLanguages")
        }
        UserDefaults.standard.synchronize()
        
        let alert = UIAlertController(title: "Done",
                                      message: "\(selectedLanguage) Selected",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            // يقفل الـ sheet بعد الضغط على OK
            self.dismiss(animated: true, completion: nil)
        }))
        
        present(alert, animated: true, completion: nil)
    }
}
