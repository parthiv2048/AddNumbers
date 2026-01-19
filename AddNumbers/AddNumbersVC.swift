//
//  ViewController.swift
//  AddNumbers
//
//  Created by Parthiv Ganguly on 1/19/26.
//

import UIKit

class AddNumbersVC: UIViewController {
    
    // MARK: Properties
    @IBOutlet weak var firstNumberTF: UITextField!
    @IBOutlet weak var secondNumberTF: UITextField!
    @IBOutlet weak var sumResultLabel: UILabel!
    
    // MARK: View Lifecycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    // MARK: Business Logic Functions
    @IBAction func addNumbersButtonPressed(_ sender: Any) {
        guard let firstNumberString = firstNumberTF.text else {
            sumResultLabel.text = "First number empty"
            return
        }
        
        guard let secondNumberString = secondNumberTF.text else {
            sumResultLabel.text = "Second number empty"
            return
        }
        
        guard let firstNumber = Int(firstNumberString) else {
            sumResultLabel.text = "First number not an Integer"
            return
        }
        
        guard let secondNumber = Int(secondNumberString) else {
            sumResultLabel.text = "Second number not an Integer"
            return
        }
        
        sumResultLabel.text = String(firstNumber + secondNumber)
    }

    @IBAction func clearValuesButtonPressed(_ sender: Any) {
        firstNumberTF.text = ""
        secondNumberTF.text = ""
        sumResultLabel.text = ""
    }
    
}

