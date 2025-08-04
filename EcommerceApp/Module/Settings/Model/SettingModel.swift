//
//  SettingModel.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 11/07/25.
//

import Foundation

class SettingModel: NSObject {
    var intTag: Int = 0
    var strImage: String = ""
    var strTitle: String = ""
    var objSectionType: SectionType = .user
    
    init(intTag: Int, strTitle: String, strImage: String, objSectionType: SectionType) {
        self.intTag = intTag
        self.strTitle = strTitle
        self.strImage = strImage
        self.objSectionType = objSectionType
    }
    
    class func settingData() -> [SettingModel] {
        return [
            SettingModel(intTag: 8, strTitle: "Push Notification", strImage: "bell", objSectionType: .user),
            SettingModel(intTag: 0, strTitle: "About Us", strImage: "info.circle", objSectionType: .contactUs),
            SettingModel(intTag: 1, strTitle: "Privacy Policy", strImage: "lock.shield", objSectionType: .contactUs),
            SettingModel(intTag: 2, strTitle: "Terms and Conditions", strImage: "doc.plaintext", objSectionType: .contactUs),
            SettingModel(intTag: 3, strTitle: "Contact Us", strImage: "phone", objSectionType: .contactUs),
            SettingModel(intTag: 4, strTitle: "Wishlist", strImage: "heart", objSectionType: .user),
            SettingModel(intTag: 5, strTitle: "Edit Profile", strImage: "person.crop.circle", objSectionType: .user),
            SettingModel(intTag: 6, strTitle: "Logout", strImage: "arrow.backward.circle", objSectionType: .logout)
        ]
    }
}

class SettingSection: NSObject {
    var strSectionTitle: String = ""
    var arrSetting: [SettingModel] = []
    
    init(strSectionTitle: String, arrSetting: [SettingModel]) {
        self.strSectionTitle = strSectionTitle
        self.arrSetting = arrSetting
    }
}

struct SettingOption {
    var title: String
    var intTag: Int = 6
}
