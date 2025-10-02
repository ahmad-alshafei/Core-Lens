import UIKit

class settingTableViewController: UITableViewController {
    
    var sections = ["Language", "Appearance"]
    var languages = ["Arabic", "English"]
    var appearances = ["System Default", "Light", "Dark"]
    
    var selectedLanguage: String = "English"
    var selectedAppearance: String = "System Default"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // استرجاع اللغة المحفوظة
        if let lang = UserDefaults.standard.stringArray(forKey: "AppleLanguages")?.first {
            selectedLanguage = (lang == "ar") ? "Arabic" : "English"
        }
        
        // استرجاع المظهر المحفوظ
        let savedAppearance = UserDefaults.standard.string(forKey: "AppAppearance") ?? "system"
        switch savedAppearance {
        case "dark": selectedAppearance = "Dark"
        case "light": selectedAppearance = "Light"
        default: selectedAppearance = "System Default"
        }
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }
    
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return sections[section]
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 0 ? languages.count : appearances.count
    }
    
    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        if indexPath.section == 0 {
            let language = languages[indexPath.row]
            cell.textLabel?.text = language
            cell.accessoryType = (language == selectedLanguage) ? .checkmark : .none
        } else {
            let appearance = appearances[indexPath.row]
            cell.textLabel?.text = appearance
            cell.accessoryType = (appearance == selectedAppearance) ? .checkmark : .none
        }
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView,
                            didSelectRowAt indexPath: IndexPath) {
        
        if indexPath.section == 0 {
            // تغيير اللغة
            selectedLanguage = languages[indexPath.row]
            if selectedLanguage == "Arabic" {
                UserDefaults.standard.set(["ar"], forKey: "AppleLanguages")
            } else {
                UserDefaults.standard.set(["en"], forKey: "AppleLanguages")
            }
            UserDefaults.standard.synchronize()
            
        } else {
            // تغيير المظهر
            selectedAppearance = appearances[indexPath.row]
            
            switch selectedAppearance {
            case "Dark":
                UserDefaults.standard.set("dark", forKey: "AppAppearance")
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let window = windowScene.windows.first {
                    window.overrideUserInterfaceStyle = .dark
                }
            case "Light":
                UserDefaults.standard.set("light", forKey: "AppAppearance")
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let window = windowScene.windows.first {
                    window.overrideUserInterfaceStyle = .light
                }
            default:
                UserDefaults.standard.set("system", forKey: "AppAppearance")
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let window = windowScene.windows.first {
                    window.overrideUserInterfaceStyle = .unspecified
                }
            }
        }
        
        UserDefaults.standard.synchronize()
        tableView.reloadSections([indexPath.section], with: .automatic)
    }
}
