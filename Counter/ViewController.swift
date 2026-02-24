//
//  ViewController.swift
//  Counter
//
//  Created by Alex Men on 24.02.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var historyChangeTextView: UITextView!
    
    private let text4Start = "История изменений:"
    private let countMin = 0
    private lazy var counter: Int = countMin {
        didSet {
                counterLabel.text = "Значение счетчика: \(counter)"
        }
    }
    
    private var currentDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter.string(from: Date())
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        resetHistoryChange()
    }
    
    func resetHistoryChange() {
        historyChangeTextView.text = text4Start
    }

    @IBAction func addCount(_ sender: Any) {
        counter += 1
        historyChangeTextView.text.append("\n\(currentDate): значение изменено на +1")
    }
    
    @IBAction func minusCount(_ sender: Any) {
        if counter > countMin {
            counter -= 1
            historyChangeTextView.text.append("\n\(currentDate): значение изменено на -1")
        } else {
            historyChangeTextView.text.append("\n\(currentDate): попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction func resetCount() {
        counter = countMin
        historyChangeTextView.text.append("\n\(currentDate): значение сброшено")
    }
}

