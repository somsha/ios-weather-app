import SwiftUI
import WidgetKit

struct WeatherView: View {
    @State private var weatherModel = WeatherModel()
    @State private var locationManager = LocationManager()
    
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    if weatherModel.isLoading {
                        ProgressView()
                        
                    }
                    
                    
                    else if let weather = weatherModel.weatherData {
                        // Plats och nuvarande temperatur
                        Text("🌏 \(locationManager.cityname)")
                            .font(.title2)
                            .foregroundColor(.white)
                        
                        Text("\(weatherEmoji(for: weather.current.temperature_2m)) \(String(format: "%.1f", weather.current.temperature_2m))°C")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                        
                        Divider()
                        
                        
                        Text("📅 7-Day Forecast:")
                            .font(.title2)
                            .foregroundColor(.white)
                        
                        ForEach(weather.daily.time.prefix(7).indices, id: \.self) { index in
                            let dayIndex = (Calendar.current.component(.weekday, from: Date()) + index - 1) % 7
                            let dayOfWeek = DateFormatter().weekdaySymbols[dayIndex]
                            
                            VStack(alignment: .leading) {
                                Text("\(dayOfWeek)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("\(weatherEmoji(for: weather.daily.temperature_2m_max[index])) Max: \(String(format: "%.1f", weather.daily.temperature_2m_max[index]))°C")
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                                Text("\(weatherEmoji(for: weather.daily.temperature_2m_min[index])) Min: \(String(format: "%.1f", weather.daily.temperature_2m_min[index]))°C")
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBlue).opacity(0.3))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    } else if let errorMessage = weatherModel.errorMessage {
                        Text(errorMessage)
                            .font(.title)
                            .foregroundColor(.white)
                    }
                }
                .padding()
            }
            .background(Color(.systemTeal))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("🌦 Weather")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                            locationManager.onLocationUpdate = { location in
                                Task {
                                    await weatherModel.loadWeather(latitude: location.coordinate.latitude, longitude: location.coordinate.longitude)
                                    print("Laddar väderdata...")
                                }
                                
                            }
                            locationManager.requestLocation()
                        }
           
        }
        .background(Color(.systemTeal))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    
    // Funktionen anpassad för att bara använda temperaturdata
    private func weatherEmoji(for temperature: Double) -> String {
        switch temperature {
        case ..<0:
            return "❄️"
        case 0..<15:
            return "🌧"
        case 15..<25:
            return "⛅️"
        default:
            return "☀️"
        }
    }
    
    
    private func weatherEmoji(for temperature: Double, precipitation: Double) -> String {
        switch temperature {
        case ..<0:
            return "❄️"
        case 0..<10 where precipitation > 0:
            return "🌧"
        case 10..<20:
            return "⛅️"
        default:
            return "☀️"
        }
    }
    
}
struct WeatherView_Previews: PreviewProvider {
    static var previews: some View {
        WeatherView()
    }
}

