//
//  ViewController.swift
//  UIAlertController
//
//  Created by UNAM on 09/08/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func showAlertBtnTapped(_ sender: Any) {
        //Crear UIview alert controller
        let alertMessage = UIAlertController(title: "¡Advertencia!", message: "¿Estás seguro de eliminar el registro?", preferredStyle: .alert)
        
        //Add action
        let okAction = UIAlertAction(title: "Ok", style: .destructive){
            _ in print("Clicked Ok")
        }
        alertMessage.addAction(okAction)
        
        let cancelAction = UIAlertAction(title: "Cancelar", style: .cancel, handler: nil)
        alertMessage.addAction(cancelAction)
        
        //Presentar alert control
        self.present(alertMessage, animated: true, completion: nil)
    }
    
    @IBAction func showDialogBoxBtnTapped(_ sender: Any) {
        let dialogBoxMessage = UIAlertController(title: "Datos", message: "Registra la siguiente información", preferredStyle: .alert)
                
                dialogBoxMessage.addTextField { (textField) in
                    textField.placeholder = "Nombre"
                }
                
                dialogBoxMessage.addTextField { (textField) in
                    textField.placeholder = "Apellido"
                }
                
                let okAction = UIAlertAction(title: "Ok", style: .default){_ in
                        if let textField1 = dialogBoxMessage.textFields?[0], let textField2 = dialogBoxMessage.textFields?[1]{
                            let name = textField1.text ?? ""
                            let lastName = textField2.text ?? ""
                            print("Name: \(name) - LastName: \(lastName)")
                    }
                }
                dialogBoxMessage.addAction(okAction)
                let cancelAction = UIAlertAction(title: "Cancelar", style: .cancel){_ in
                    print("Cancelado")
                }
                dialogBoxMessage.addAction(cancelAction)
                
                
                present(dialogBoxMessage, animated: true)
    }
    
    
    @IBAction func callShowFunctionBtnTapped(_ sender: Any) {
        //Uso solamente de función
        show(warning: "Atencion!")
    }
    
    
    @IBAction func callAskFunctionBtnTapped(_ sender: Any) {
        ask(title: "Atencion", question: "¿Quieres eliminar todo?", isDangerousAction: true, delegate: {agreed in
            if agreed == true {
                print("Se elimino todo")
            }else{
                print("Se canceló la acción")
            }
        })
    }
    
    
    @IBAction func callAskInputFunctionTapped(_ sender: Any) {
        ask(title: "Información Requerida", question: "¿Como te llamas?", placeholder: "Escribe tu nombre", keyboardType: .default, delegate: {answer in
            if let answer = answer {
                print("Hola \(answer)!")
            }
        })
    }
    
}

