//
//  ViewController.swift
//  AddNumbers
//
//  Created by Parthiv Ganguly on 1/19/26.
//

import UIKit

class AddNumbersVC: UIViewController {

    @IBOutlet weak var firstNumberTF: UITextField!
    
    @IBOutlet weak var secondNumberTF: UITextField!
    
    
    @IBOutlet weak var sumResultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func addNumbersButtonPressed(_ sender: Any) {
        
        guard let firstNumberString = firstNumberTF.text else {
            print("First number not input")
            return
        }
        
        guard let secondNumberString = secondNumberTF.text else {
            print("Second number not input")
            return
        }
        
        guard let firstNumber = Int(firstNumberString) else {
            print("First number can't be converted to Int")
            return
        }
        
        guard let secondNumber = Int(secondNumberString) else {
            print("Second number can't be converted to Int")
            return
        }
        
        sumResultLabel.text = String(firstNumber + secondNumber)
    }
    


}

