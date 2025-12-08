//
//  NoteStruct.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//

import Foundation

struct Note: Codable {

    // Основное
    let title: String

    // Дата создания заметки
    let date: String
    let time: String

    // Погода
    let city: String
    let temperature: Double
    let feelsLike: Double
    let description: String
    let icon: String
}
