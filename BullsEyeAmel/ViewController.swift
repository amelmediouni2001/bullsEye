//
//  ViewController.swift
//  BullsEyeAmel
//
//  Created by Mac Mini on 6/10/2025.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    // Le label qui affiche le nombre cible à atteindre (le gros nombre en haut)
    @IBOutlet var targetLabel: UILabel!
    
    // Le slider que l'utilisateur bouge pour choisir un nombre
    @IBAction func slider(_ sender: Any) {
    }
    
    // Le label qui affiche le numéro du round actuel
    @IBOutlet var round: UILabel!
    
    // Le label qui affiche le score actuel du joueur
    @IBOutlet var score: UILabel!
    
    // Cette fonction s'exécute quand on appuie sur le bouton de retour (Start Over)
    @IBAction func returnButton(_ sender: Any) {
    }
    
    // Cette fonction s'exécute quand on appuie sur le bouton "Hit Me!"
    @IBAction func hitMeButton(_ sender: Any) {
    }
    
    
}

	
