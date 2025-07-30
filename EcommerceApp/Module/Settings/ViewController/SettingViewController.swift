//
//  SettingViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 11/07/25.
//

import UIKit

class SettingViewController: UIViewController {

    @IBOutlet weak var tblSetting: UITableView!
    
    var arrIdentifier: [SettingModel] = SettingModel.settingData()
    var arrSectionType: [SettingSection] = []
    var arrProductList: [ProductModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Settings"
        self.navigationController?.navigationBar.isHidden = false
        UITableView.appearance().sectionHeaderTopPadding = 0
        
        let arrSection = SettingModel.settingData()
        
        arrSectionType.append(SettingSection(strSectionTitle: "User", arrSetting: arrSection.filter {$0.objSectionType == .user}))
        arrSectionType.append(SettingSection(strSectionTitle: "Contact Us", arrSetting: arrSection.filter({$0.objSectionType == .contactUs})))
        arrSectionType.append(SettingSection(strSectionTitle: "Logout", arrSetting: arrSection.filter({$0.objSectionType == .logout})))
        
        tblSetting.register(UINib(nibName: "SettingTableViewCell", bundle: nil), forCellReuseIdentifier: "SettingTableViewCell")
        
    }
}
