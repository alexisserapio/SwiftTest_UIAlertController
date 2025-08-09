//
//  UIViewControllerExtension.swift
//  UIAlertController
//
//  Created by UNAM on 09/08/25.
//

import Foundation
import UIKit

extension UIViewController {
    
func show(error: String) {
        let alert = UIAlertController(title: "Error", message:error, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Aceptar", style:.cancel, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    func show(warning: String) {
        let alert = UIAlertController(title: "Alerta",message: warning, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style:.cancel, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    
    func ask(title: String?, question: String?,
                 positiveButtonTitle: String = "Aceptar", negativeButtonTitle:
             String = "Cancelar", isDangerousAction: Bool = false, delegate: @escaping (_ agreed: Bool) -> Void) {
        let alert = UIAlertController(title: title, message:question, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title:positiveButtonTitle, style: isDangerousAction ? .destructive : .default) { (_) in
            delegate(true)
        })
        
        alert.addAction(UIAlertAction(title:negativeButtonTitle, style: .cancel) { (_) in
            delegate(false)
        })
        present(alert, animated: true, completion: nil)
    }
    
    func ask(title: String?, question: String?, placeholder:String?, keyboardType:UIKeyboardType = .default, delegate:@escaping (_ answer: String?) -> Void) {
            let alert = UIAlertController(title: title, message:question, preferredStyle: .alert)
            alert.addTextField { (textField) in
                textField.placeholder = placeholder
                textField.keyboardType = keyboardType
            }
            alert.addAction(UIAlertAction(title: "Aceptar" ,style:.default) {(_) in
                let answer = alert.textFields?.first?.text
                delegate(answer)
            })
            alert.addAction(UIAlertAction(title: "Cancelar", style:.cancel) { (_) in
                delegate(nil)
            })
            present(alert, animated: true, completion: nil)
        }
}
