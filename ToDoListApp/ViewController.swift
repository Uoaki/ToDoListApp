//
//  ViewController.swift
//  ToDoListApp
//
//  Created by 파루파루상 on 2025/10/30.
//

import UIKit

class ViewController: UIViewController {
    
    //　test
    @IBOutlet weak var inputContainerView: UIView!
    @IBOutlet weak var checkBox: UIButton!
    @IBOutlet weak var todoTextField: UITextField!
    
    private var inputViewContainer: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        inputContainerView.isHidden = true
        setupCheckbox()
        setupTapGesture()
    }

    @IBAction func addBtn(_ sender: UIButton) {
        inputContainerView.isHidden = false
        todoTextField.becomeFirstResponder()
    }
    
    @objc func checkBtn(_ sender: UIButton) {
        sender.isSelected.toggle()
    }
    
    @objc private func handleTapOutside() {
        view.endEditing(true)
        
        if todoTextField.text?.isEmpty == true {
            inputContainerView.isHidden = true
        }
    }
    
    private func setupCheckbox() {
        let unchecked = UIImage(systemName: "square")
        let checked = UIImage(systemName: "checkmark.square")
        
        checkBox.setImage(unchecked, for: .normal)
        checkBox.setImage(checked, for: .selected)
        checkBox.addTarget(self, action: #selector(checkBtn(_:)), for: .touchUpInside)
    }
    
    private func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOutside))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
}

