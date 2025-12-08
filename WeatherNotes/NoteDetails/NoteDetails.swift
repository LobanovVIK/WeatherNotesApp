//
//  NoteDetails.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//

import UIKit

class NoteDetails: UIViewController {

    var note: Note?
    
    @IBOutlet weak var noteName: UILabel!
    @IBOutlet weak var noteData: UILabel!
    @IBOutlet weak var noteTime: UILabel!
    
    @IBOutlet weak var noteCity: UILabel!
    
    @IBOutlet weak var noteDiscription: UILabel!
    
    @IBOutlet weak var noteTemperature: UILabel!
    
    @IBOutlet weak var noteFeelsLike: UILabel!
    
    @IBOutlet weak var imageNote: UIImageView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
     //   view.backgroundColor = .systemYellow
        // Do any additional setup after loading the view.
        
        title = "Details"
        
        guard let note = note else { return }
         noteName.text = note.title
         noteData.text = note.date
         noteTime.text = note.time
         noteCity.text = note.city
         noteDiscription.text = note.description
         noteTemperature.text = "\(note.temperature)°C"
         noteFeelsLike.text = "Ощущается как \(note.feelsLike)°C"

         // Картинка погоды
         imageNote.image = UIImage(named: note.icon)
            
           
        
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
