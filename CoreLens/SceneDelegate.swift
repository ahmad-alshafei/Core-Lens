//
//  SceneDelegate.swift
//  CoreLens
//
//  Created by AhmadALshafei on 9/30/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let window = UIWindow(windowScene: windowScene)
        self.window = window
        
        // هنا بيتحدد RootViewController بتاعك
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let rootVC = storyboard.instantiateInitialViewController()
        window.rootViewController = rootVC
        window.makeKeyAndVisible()
        
        // ✅ تطبيق المظهر المحفوظ
        applySavedAppearance()
    }
    
    func applySavedAppearance() {
        let savedAppearance = UserDefaults.standard.string(forKey: "AppAppearance") ?? "system"
        
        switch savedAppearance {
        case "dark":
            window?.overrideUserInterfaceStyle = .dark
        case "light":
            window?.overrideUserInterfaceStyle = .light
        default:
            window?.overrideUserInterfaceStyle = .unspecified
        }
    }
    
    // باقي الدوال الافتراضية بتاعة SceneDelegate مش محتاجين نغير فيها
}
