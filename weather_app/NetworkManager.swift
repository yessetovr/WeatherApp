//
//  NetworkManager.swift
//  weather_app
//
//  Created by Райымбек Есетов on 02.09.2025.
//
import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}

    private let apiKey = "a7b086cac2e10e72f4d8bf66b7695ece" // получи на https://openweathermap.org

    func fetchWeather(for city: String, completion: @escaping (Weather?) -> Void) {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                if let weather = self.parseJSON(data) {
                    completion(weather)
                } else {
                    completion(nil)
                }
            } else {
                completion(nil)
            }
        }.resume()
    }

    private func parseJSON(_ data: Data) -> Weather? {
        do {
            let decodedData = try JSONDecoder().decode(WeatherResponse.self, from: data)
            return Weather(
                city: decodedData.name,
                temperature: decodedData.main.temp,
                description: decodedData.weather.first?.description ?? "",
                icon: decodedData.weather.first?.icon ?? ""
            )
        } catch {
            print(error)
            return nil
        }
    }
}

struct WeatherResponse: Codable {
    let name: String
    let main: Main
    let weather: [WeatherInfo]
}

struct Main: Codable {
    let temp: Double
}

struct WeatherInfo: Codable {
    let description: String
    let icon: String
}


