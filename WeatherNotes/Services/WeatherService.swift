//
//  WeatherService.swift
//  WeatherNotes
//
//  Created by Lobanov Viktor on 08.12.2025.
//
import Foundation

class WeatherService {
    
    private let apiKey = "11cfa252bfa5f78a4629943e24461d9f"
    
    // по умолчанию берем КИЕВ для другого города нужно что то придумывать подключать МАПКит или что то еще !
    
    func getWeatherForKyiv(completion: @escaping (WeatherResponse?) -> Void) {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=Kyiv&appid=\(apiKey)&units=metric&lang=ru"
        guard let url = URL(string: urlString) else {
            print("❌ Ошибка: неверный URL")
            completion(nil)
            return
        }
        
        print("🌐 Отправляем запрос к OpenWeather API для Киева...")
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                print("❌ Ошибка запроса: \(error.localizedDescription)")
                completion(nil)
                return
            }
            
            guard let data = data else {
                print("❌ Ошибка: данные не получены")
                completion(nil)
                return
            }
            // 🔹 Печатаем "сырой" JSON
            if let jsonString = String(data: data, encoding: .utf8) {
                print("🌐 Сырой JSON от сервера:")
                print(jsonString)
            }
            
            do {
                let weather = try JSONDecoder().decode(WeatherResponse.self, from: data)
                
                // 🔹 Логи для проверки
                print("✅ Получен ответ от OpenWeather:")
                print("Город: \(weather.name)")
                print("Температура: \(weather.main.temp)°C")
                print("Описание: \(weather.weather.first?.description ?? "нет")")
                print("Время (dt): \(weather.dt)")
                
                completion(weather)
            } catch {
                print("❌ Ошибка декодирования JSON: \(error.localizedDescription)")
                completion(nil)
            }
        }.resume()
    }
}
