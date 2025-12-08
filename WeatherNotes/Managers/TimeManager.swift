//
//  TimeManager.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//

import Foundation

final class TimeManager {

    static let shared = TimeManager()
    private init() {}

    /// Текущая дата (dd.MM.yyyy)
    func currentDate() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = .current
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.string(from: Date())
    }

    /// Текущее время (HH:mm)
    func currentTime() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = .current
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: Date())
    }
}

