//
//  NotesStorage.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//
import Foundation

final class NotesStorage {

    static let shared = NotesStorage()
    private init() {}

    private let key = "weather_notes"

    // Получить все заметки
    func getNotes() -> [Note] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let notes = try? JSONDecoder().decode([Note].self, from: data)
        else {
            return []
        }
        return notes
    }

    // Сохранить новую заметку
    func save(note: Note) {
        var notes = getNotes()
        notes.append(note)

        if let data = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    
    
    
}

