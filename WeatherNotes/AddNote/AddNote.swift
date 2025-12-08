//
//  AddNote.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//

import UIKit

class AddNote: UIViewController {

    // Сервис погоды
    let weatherService = WeatherService()
    var currentWeather: WeatherResponse?
    
    
    @IBOutlet weak var myNoteText: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemYellow
        title = "ADD Note"
        // Do any additional setup after loading the view.
        
        myNoteText.becomeFirstResponder()
        myNoteText.keyboardType = .default
        myNoteText.returnKeyType = .done
        myNoteText.delegate = self
        
        let tapGesture = UITapGestureRecognizer(
               target: self,
               action: #selector(hideKeyboard)
           )
           view.addGestureRecognizer(tapGesture)
        
        fetchWeather()
        
        
    }
    
    
    
    @objc func hideKeyboard() {
        view.endEditing(true)
    }
 
    
    func fetchWeather() {
        weatherService.getWeatherForKyiv { weather in
            DispatchQueue.main.async {
                if let weather = weather {
                    self.currentWeather = weather
                }
            }
        }
    }

    
    
    
    @IBAction func sevePressButton(_ sender: Any) {

        guard let text = myNoteText.text, !text.isEmpty else {
            print("❌ Пустая заметка")
            return
        }

        guard let weather = currentWeather,
              let weatherInfo = weather.weather.first else {
            print("❌ Нет данных погоды")
            return
        }

        let note = Note(
            title: text,
            date: TimeManager.shared.currentDate(),
            time: TimeManager.shared.currentTime(),
            city: weather.name,
            temperature: weather.main.temp,
            feelsLike: weather.main.feels_like,
            description: weatherInfo.description,
            icon: weatherInfo.icon
        )

        NotesStorage.shared.save(note: note)

        print("✅ Заметка сохранена")

        navigationController?.popViewController(animated: true)
    }

   
    
    
    
    
    
    //end Class
}





extension AddNote: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
