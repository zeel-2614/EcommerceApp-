//
//  SettingViewController+UITableViewDelegate+UITableViewDataSource.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 11/07/25.
//
import Foundation
import UIKit

extension SettingViewController: UITableViewDelegate {
    
}

extension SettingViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let objData = arrSectionType[section]
        return objData.arrSetting.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return arrSectionType.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : SettingTableViewCell = tableView.dequeueReusableCell(withIdentifier: "SettingTableViewCell", for: indexPath) as! SettingTableViewCell
        let model = arrSectionType[indexPath.section].arrSetting[indexPath.row]
        cell.ConfigureCell(product: model)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            
        let selectedItem = arrSectionType[indexPath.section].arrSetting[indexPath.row]
        switch selectedItem.intTag {
            case 0:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let avc = storyboard.instantiateViewController(withIdentifier: "AboutUsUsingWebviewViewController") as? AboutUsUsingWebviewViewController {
                avc.objPageType = .AboutUs
                self.navigationController?.pushViewController(avc, animated: true)
            }
            case 1:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let avc = storyboard.instantiateViewController(withIdentifier: "AboutUsUsingWebviewViewController") as? AboutUsUsingWebviewViewController {
                avc.objPageType = .PrivacyPolicy
                self.navigationController?.pushViewController(avc, animated: true)
            }
            case 2:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let avc = storyboard.instantiateViewController(withIdentifier: "AboutUsUsingWebviewViewController") as? AboutUsUsingWebviewViewController {
                avc.objPageType = .TermsAndConditions
                self.navigationController?.pushViewController(avc, animated: true)
            }
            case 3:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let cvc = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as? ContactUsViewController {
                self.navigationController?.pushViewController(cvc, animated: true)
            }
            case 4:
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pvc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
                pvc.arrProduct = app.arrWishlist
                pvc.arrMainArray = app.arrWishlist
                pvc.objRedirect = .Wishlist
                self.navigationController?.pushViewController(pvc, animated: true)
            }
            case 5:
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let rvc = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as? RegisterViewController {
                rvc.objProfile = .EditProfile
                self.navigationController?.pushViewController(rvc, animated: true)
            }
            case 6:
            showAlert(title: "Logout", message: "Are you sure you want to logout?")
            default:
            break
        }
            
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            
        alert.addAction(UIAlertAction(title: "Cancel", style: .default, handler: {_ in
                
        }))
        
        alert.addAction(UIAlertAction(title: "Logout", style: .destructive, handler: {_ in
            KeychainHelper.delete(key: "LoginStatus")

            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let lvc = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController {
                self.navigationController?.pushViewController(lvc, animated: true)
            }
        }))
            
        self.present(alert, animated: true)
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let width = tableView.bounds.width
        let view: UIView = UIView(frame: CGRect(x:0, y:0, width: width, height: 50));
        
        let lblHeaderName: UILabel = UILabel(frame: CGRect(x:16, y:0, width: width - 32, height: 50))
        
        lblHeaderName.text = arrSectionType[section].strSectionTitle
        lblHeaderName.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        
        view.addSubview(lblHeaderName)
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }
    
}

enum PageType {
    case PrivacyPolicy
    case TermsAndConditions
    case AboutUs
    case Wishlist
    case EditProfile
    case ProductList
    case Register
}

enum SectionType: String {
    case user = "user"
    case contactUs = "contactUs"
    case logout = "logout"
}
