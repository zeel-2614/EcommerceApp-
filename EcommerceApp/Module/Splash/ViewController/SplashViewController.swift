//
//  SplashViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit

class SplashViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Splash"
        self.navigationController?.navigationBar.isHidden = true

        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        sleep(3)
        
        if KeychainHelper.get(key: "LoginStatus") == "true"  {
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pvc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
                self.navigationController?.pushViewController(pvc, animated: true)
            }
        } else {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let lvc = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController {
                self.navigationController?.pushViewController(lvc, animated: true)
            }
        }
    }

}
