//
//  AboutUsUsingWebviewViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 24/07/25.
//

import UIKit
import WebKit

class AboutUsUsingWebviewViewController: UIViewController {

    @IBOutlet weak var aboutUsWebView: WKWebView!
    @IBOutlet weak var indicator: UIActivityIndicatorView!
    
    var objPageType: PageType = .AboutUs
    
    override func viewDidLoad() {
        super.viewDidLoad()
        aboutUsWebView.navigationDelegate = self
        
        if objPageType == .AboutUs {
            self.title = "About Us"
            if let url = URL(string: "https://corporate.flipkart.net/about-us") {
                aboutUsWebView.load(URLRequest(url: url))
            }
        } else if objPageType == .PrivacyPolicy {
            self.title = "Privacy Policy"
            if let url = URL(string: "https://www.flipkart.com/pages/privacypolicy") {
                aboutUsWebView.load(URLRequest(url: url))
            }
        } else if objPageType == .TermsAndConditions {
            self.title = "Terms & Conditions"
            if let url = URL(string: "https://www.flipkart.com/pages/terms") {
                aboutUsWebView.load(URLRequest(url: url))
            }
        }
        
        self.navigationController?.navigationBar.isHidden = false
    }
}

extension AboutUsUsingWebviewViewController: WKNavigationDelegate {
    // Called when navigation starts
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        indicator.startAnimating()
        indicator.isHidden = false
    }
    // Called when navigation finishes
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        indicator.stopAnimating()
        indicator.isHidden = true
    }
    // Called when navigation fails
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        indicator.stopAnimating()
        indicator.isHidden = true
    }
}
