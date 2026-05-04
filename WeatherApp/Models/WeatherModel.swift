//
//  WeatherModel.swift
//  WeatherApp
//
//  Created by Somayeh Shakhali on 2024-01-28.
//

import Foundation
import Observation
import WidgetKit

@Observable
class WeatherModel{
    var weatherData: WeatherData?
    var isLoading = false
    var errorMessage: String? = nil
    
    
    func loadWeather(latitude: Double, longitude: Double) async {
        print("Laddar väderdata för latitud: \(latitude), longitud: \(longitude)...")
        
        
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(latitude)&longitude=\(longitude)&current=temperature_2m&daily=temperature_2m_max,temperature_2m_min"
        
        guard let url = URL(string: urlString) else {
            await MainActor.run {
                self.errorMessage = "Ogiltig URL"
            }
            return
        }
        
     isLoading = true
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodedData = try JSONDecoder().decode(WeatherData.self, from: data)
            print("Väderdata laddad: \(decodedData)")
            
            
            DispatchQueue.main.async {
                self.weatherData = decodedData
                self.isLoading = false
                self.errorMessage = nil
                
                // Spara temperaturdata här
                if let userDefaults = UserDefaults(suiteName: "group.weather.mystuff") {
                    userDefaults.set(decodedData.current.temperature_2m, forKey: "currentTemp")
                    WidgetCenter.shared.reloadAllTimelines()
                }

            }
        } catch {
            DispatchQueue.main.async {
                self.isLoading = false
                self.errorMessage = "Misslyckades med att ladda eller avkoda väderdata: \(error.localizedDescription)"
            }
            print("Fel vid laddning av väderdata: \(error)")
        }
    }
}
