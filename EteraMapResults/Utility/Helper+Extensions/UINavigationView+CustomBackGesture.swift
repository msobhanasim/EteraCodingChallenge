//
//  UINavigationView+CustomBackGesture.swift
//  EteraMapResults
//
//  Created by Sobhan on 16/12/2025.
//

import UIKit

extension UINavigationController: @retroactive UIGestureRecognizerDelegate {
    open override func viewDidLoad() {
        super.viewDidLoad()
        
        interactivePopGestureRecognizer?.delegate = self
        
    }
    
    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        let isThereStackedViewControllers = viewControllers.count > 1
        
        return isThereStackedViewControllers
        
    }
    
    private func setupFullWidthBackGesture() {
        // The trick here is to wire up our full-width `fullWidthBackGestureRecognizer` to execute the same handler as
        // the system `interactivePopGestureRecognizer`. That's done by assigning the same "targets" (effectively
        // object and selector) of the system one to our gesture recognizer.
        guard
            let interactivePopGestureRecognizer = interactivePopGestureRecognizer,
            let targets = interactivePopGestureRecognizer.value(forKey: "targets")
        
        else {
            return
        }
        
        let fullWidthBackGestureRecognizer = UIPanGestureRecognizer()
        
        fullWidthBackGestureRecognizer.setValue(targets, forKey: "targets")
    
        fullWidthBackGestureRecognizer.delegate = self
        
        view.addGestureRecognizer(fullWidthBackGestureRecognizer)
        
    }
}
