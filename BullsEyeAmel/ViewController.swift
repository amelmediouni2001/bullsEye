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
        
        let diff = abs(Int(mSlider.value.round()) - random)
        
        
        
        
        
        
    }
    
    
    
    
    
    
    //IBActions
    
    @IBAction func hitMeAction(_ sender: Any) {
    }
    
    
    @IBAction func resetGameAction(_ sender: UIButton) {
        
        
        //resetGame
        loadGame()
    }
    


    
    
}

	
