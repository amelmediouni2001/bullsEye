//
//  ViewController.swift
//  BullsEyeAmel
//
//  Created by Mac Mini on 6/10/2025.
//

import UIKit

class ViewController: UIViewController {
    
    
    //var
    var score = 0
    var round = 0
    var random = 0
    
    
     
    
    //widgets
    
    @IBOutlet weak var mSlider: UISlider!
    @IBOutlet weak var randomValueLabel: UILabel!
    @IBOutlet weak var scoreValueLabel: UILabel!
    @IBOutlet weak var roundValueLabel: UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        loadGame()
    }
    
    // functions
    
    func generateRandom() -> Int {
        return Int.random(in: 1..<100)
    }
    
    func loadGame(){
        
        score = 0
        round = 1
        random = generateRandom()
        
        scoreValueLabel.text = String(score)
        roundValueLabel.text = String(round)
        randomValueLabel.text = String(random)
        
        mSlider.value = 50
        mSlider.setThumbImage(UIImage(named: "SliderThumb-Normal"), for: .normal)
        
        
        
    }
    
    func playGame(){
        
        let diff = abs(Int(mSlider.value.rounded()) - random)
        
        if diff == 0 {
            score += 100
            promptAlert(titre: "Good!", message: "Bull's eye")
            
        }else if diff <= 5 {
            
            score += 50
            promptAlert(titre: "Close", message: "Try again")

        }else {
            
            promptAlert(titre: "Failed!", message: "Not even close")

        }
        
        updateLabels()
        
    }
    
    func updateLabels(){
        round += 1
        random = generateRandom()
        
        scoreValueLabel.text = String(score)
        roundValueLabel.text = String(round)
        randomValueLabel.text = String(random)
        
        mSlider.value = 50
    }
    
    func promptAlert(titre: String, message: String) {
        
        let alert = UIAlertController (title: titre, message: message, preferredStyle: .alert)
        let action = UIAlertAction(title: "Got it !", style: .cancel, handler: nil)
        
        alert.addAction(action)
        self.present(alert, animated: true)
    }
    
    
    
    
    
    //IBActions
    
    @IBAction func hitMeAction(_ sender: Any) {
    }
    
    
    @IBAction func resetGameAction(_ sender: UIButton) {
        
        
        //resetGame
        loadGame()
    }
    


    
    
}

	
