//
//  AddAddressViewController+UITextFieldDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 22/07/25.
//

import Foundation
import UIKit

extension AddAddressViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == txtState || textField == txtCity {
            return false // block typing
        }
        return true
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == txtState {
            isSelectingState = true
            pickerView.reloadAllComponents()
            if let selectedState = txtState.text,
               let index = stateList.firstIndex(of: selectedState) {
                pickerView.selectRow(index, inComponent: 0, animated: false)
            }
        } else if textField == txtCity {
            isSelectingState = false
            if txtState.text?.isEmpty ?? true {
                UIAlertController.showAlert(title: "Error", message: "Please select a state first.", viewController: self)
                textField.resignFirstResponder()
            } else {
                pickerView.reloadAllComponents()
                if let selectedCity = txtCity.text,
                   let index = cityList.firstIndex(of: selectedCity) {
                    pickerView.selectRow(index, inComponent: 0, animated: false)
                }
            }
        }
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case txtFirstName:
            txtFirstName.resignFirstResponder()
            txtLastName.becomeFirstResponder()
            
        case txtLastName:
            txtLastName.resignFirstResponder()
            txtEmail.becomeFirstResponder()
            
        case txtEmail:
            txtEmail.resignFirstResponder()
            txtMobileNo.becomeFirstResponder()
            
        case txtMobileNo:
            txtMobileNo.resignFirstResponder()
            txtAge.becomeFirstResponder()
            
        case txtAge:
            txtAge.resignFirstResponder()
            txtState.becomeFirstResponder()
            
        case txtState:
            txtState.resignFirstResponder()
            txtCity.becomeFirstResponder()
            
        case txtCity:
            txtCity.resignFirstResponder()
            txtAddress1.becomeFirstResponder()
            
        case txtAddress1:
            txtAddress1.resignFirstResponder()
            txtAddress2.becomeFirstResponder()
            
        case txtAddress2:
            txtAddress2.resignFirstResponder()
            txtPincode.becomeFirstResponder()
            
        case txtPincode:
            txtPincode.resignFirstResponder()
            
        default:
            textField.resignFirstResponder()
        }
        return true
    }
}

extension AddAddressViewController: UIPickerViewDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return isSelectingState ? stateList.count : cityList.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return isSelectingState ? stateList[row] : cityList[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if isSelectingState {
            selectedState = stateList[row]
            txtState.text = selectedState
            // Load cities for the selected state
            cityList = AddressModel.cities(forState: selectedState!)
            txtCity.text = "" // reset city if state changes
            txtCity.isUserInteractionEnabled = true
        } else {
            selectedCity = cityList[row]
            txtCity.text = selectedCity
        }
    }
}
