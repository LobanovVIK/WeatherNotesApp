//09-20
//  MainVC.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//

import UIKit

class MainVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var tableNote: UITableView!
    
    // Сервис погоды тест
    //let weatherService = WeatherService()
    
    private var notes: [Note] = []
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadNotes()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Weather Notes"
        // Do any additional setup after loading the view.
        
        // убирает надпись предыдущего окна  
        navigationItem.backButtonTitle = ""
        
        setupNavigationBar()
        setupTableView()
        loadNotes()
        // 🔹 Запуск запроса для теста
         //     fetchWeatherTest()
        
        let notes = NotesStorage.shared.getNotes()
        print(notes)
    }
    
    
    // все по внешнему виду
    private func setupNavigationBar() {
           //  Title
           title = "Weather Notes"
           
           //  Кнопка "+"
           let addButton = UIBarButtonItem(
               barButtonSystemItem: .add,
               target: self,
               action: #selector(addNoteTapped)
           )
           navigationItem.rightBarButtonItem = addButton
           
           //  Сегмент для темы
           let items = ["☀️", "🌙"]
           let themeSegment = UISegmentedControl(items: items)
           themeSegment.selectedSegmentIndex = traitCollection.userInterfaceStyle == .dark ? 1 : 0
           themeSegment.addTarget(self, action: #selector(themeChanged(_:)), for: .valueChanged)
           navigationItem.leftBarButtonItem = UIBarButtonItem(customView: themeSegment)
       }
    
    // MARK: - TableView Setup
        private func setupTableView() {
            tableNote.delegate = self
            tableNote.dataSource = self
            tableNote.register(UINib(nibName: "NoteCell", bundle: nil), forCellReuseIdentifier: "NoteCell")
        }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        notes.count
     }
     
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
         let note = notes[indexPath.row]

            guard let cell = tableView.dequeueReusableCell(withIdentifier: "NoteCell", for: indexPath) as? NoteCell else {
                return UITableViewCell()
            }

            cell.titleLabel.text = note.title
            cell.dateLabel.text = note.date
            cell.timeLabel.text = note.time
            cell.tempLabel.text = "\(note.temperature)°C"

            // Погода
            cell.weatherImageView.image = UIImage(named: note.icon)
            return cell
         
     }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let note = notes[indexPath.row]

        // Инициализация контроллера из сториборда
        let storyboard = UIStoryboard(name: "NoteDetails", bundle: nil)
        if let detailVC = storyboard.instantiateViewController(withIdentifier: "NoteDetails") as? NoteDetails {
            detailVC.note = note // передаём выбранную заметку
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
    
    // MARK: - Actions
    // экшин кнопки
    @objc private func addNoteTapped() {
        // тут будет переход
        print("Add note tapped")
        let storyboard = UIStoryboard(name: "AddNote", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "AddNote")
          
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // переключение темы  - потом в отдельный Мэнеджер
    @objc private func themeChanged(_ sender: UISegmentedControl) {
        let style: UIUserInterfaceStyle = sender.selectedSegmentIndex == 0 ? .light : .dark

        if let windowScene = view.window?.windowScene {
            for window in windowScene.windows {
                window.overrideUserInterfaceStyle = style
            }
        }
    }

    private func loadNotes() {
           notes = NotesStorage.shared.getNotes()
           tableNote.reloadData()
       }
    
    
    
    
    
    
    

    
// конец класса
}
