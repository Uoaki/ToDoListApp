//
//  ViewController.swift
//  ToDoListApp
//
//  Created by 파루파루상 on 2025/10/30.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var inputContainerView: UIView!
    @IBOutlet weak var checkBox: UIButton!
    @IBOutlet weak var todoTextField: UITextField!
    @IBOutlet weak var addBtnTitle: UIButton!
    
    private var inputViewContainer: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        inputContainerView.isHidden = true
        setupAddBtn()
        setupCheckbox()
        setupTapGesture()
    }

    @IBAction func addBtnTapped(_ sender: UIButton) {
        inputContainerView.isHidden = false
        todoTextField.becomeFirstResponder()
    }
    
    @objc func checkBtn(_ sender: UIButton) {
        sender.isSelected.toggle()

        if let todoText = todoTextField.text {
            if sender.isSelected == true {
                let attributeString: NSMutableAttributedString = NSMutableAttributedString(string: todoText)
                    attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 2, range: NSRange(location: 0, length: attributeString.length))
                todoTextField.attributedText = attributeString
            } else {
                todoTextField.text = todoText
            }
        }
    }
    
    @objc private func handleTapOutside() {
        view.endEditing(true)
        
        if todoTextField.text?.isEmpty == true {
            inputContainerView.isHidden = true
        }
    }
    
    private func setupAddBtn() {
        addBtnTitle.setImage(UIImage(systemName: "plus"), for: .normal)
        addBtnTitle.setTitle("", for: .normal)
    }
    
    private func setupCheckbox() {
        let unchecked = UIImage(systemName: "square")
        let checked = UIImage(systemName: "checkmark.square")
        
        checkBox.setTitle("", for: .normal)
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

