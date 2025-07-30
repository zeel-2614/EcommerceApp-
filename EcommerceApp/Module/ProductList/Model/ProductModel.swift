//
//  ProductModel.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import Foundation

class ProductModel: Codable {
    var productId: Int = 0
    var strName: String = ""
    var doublePrice: Double = 0.0
    var strCategory: String = ""
    var intQuantity: Int?
    var categoryId: Int = 0
    var strDescription: String = ""
    var strDescription2: String = ""
    var strImage1: String = ""
    var isAddedToFavourite: Bool?
    var objProductCategory: String = ""
    
    var arrImageNames: [String] = []
    
    init(strName: String, doublePrice: Double, strCategory: String, strDescription: String, strDescription2: String, strImage1: String, arrImageNames: [String], objProductCategory: String) {
        self.strName = strName
        self.doublePrice = doublePrice
        self.strCategory = strCategory
        self.strDescription = strDescription
        self.strDescription2 = strDescription2
        self.strImage1 = strImage1
        self.arrImageNames = arrImageNames
        self.objProductCategory = objProductCategory
    }
    
    func showCategoryPriceDescription() -> String {
        return "Category: \(strCategory)\nPrice: \(doublePrice)\nDescription: \(strDescription)"
    }
    
    class func loadProductFromjsonFile() -> [ProductModel] {
        guard let filePath = Bundle.main.url(forResource: "products", withExtension: "json") else {
            print("Products Json file not found")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let arrProduct = try JSONDecoder().decode([ProductModel].self, from: data)
            print(arrProduct)
            return arrProduct
        } catch {
            print(error.localizedDescription)
        }
        return []
    }
    
    class func loadCategoryFromjsonFile() -> [CategoryModel] {
        guard let filePath = Bundle.main.url(forResource: "categories", withExtension: "json") else {
            print("Products Json file not found")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let arrProduct = try JSONDecoder().decode([CategoryModel].self, from: data)
            print(arrProduct)
            return arrProduct
        } catch {
            print(error.localizedDescription)
        }
        return []
    }
    
    class func convertToArrayOfDictionaries<T: Encodable>(_ objects: [T]) -> [[String: Any]]? {
        do {
            let data = try JSONEncoder().encode(objects)
            let array = try JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]]
            return array
        } catch {
            print("Error converting array to dictionary array: \(error)")
            return nil
        }
    }
}

class CategoryModel: Codable {
    var categoryId: Int = 0
    var categoryName: String = ""
    var categoryDisplayName: String = ""
}

