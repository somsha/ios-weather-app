import Foundation
import CoreLocation
import Observation
import WidgetKit

@Observable
class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let locationManager = CLLocationManager()
    private let geocoder = CLGeocoder()
    var location: CLLocation?
    var address: CLPlacemark?
    var weatherModel: WeatherModel?
    var cityname = " "
    var onLocationUpdate: ((CLLocation) -> Void)?
    
    

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        
    }
    
    

    func requestLocation() {
        if locationManager.authorizationStatus == .notDetermined {
                    locationManager.requestWhenInUseAuthorization()
                } else {
                    locationManager.requestLocation()
                }
    }

    func reverseGeocodeLocation(_ location: CLLocation) {
            Task {
                let placemarks = try? await geocoder.reverseGeocodeLocation(location)
                address = placemarks?.last
                self.cityname = self.address?.locality ?? "unknown"

            }
        }


    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        if locationManager.authorizationStatus != .denied {
            locationManager.requestLocation()
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            location = locations.last
            if let location = location {
                reverseGeocodeLocation(location)
                onLocationUpdate?(location) // Meddela WeatherView om den nya platsen
            }
        }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        
        print("Location manager error: \(error.localizedDescription)")
        
    }
}


