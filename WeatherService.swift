import Foundation
import CoreLocation

class WeatherService: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var weatherInfo: WeatherInfo?
    @Published var locationError: String?
    
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        setupLocationManager()
    }
    
    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    func requestLocationAndWeather() {
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .denied, .restricted:
            locationError = "位置情報の利用が許可されていません"
        case .authorizedWhenInUse, .authorizedAlways:
            locationManager.requestLocation()
        @unknown default:
            locationError = "位置情報の取得に失敗しました"
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        fetchWeatherForLocation(location)
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        locationError = "位置情報の取得に失敗しました: \(error.localizedDescription)"
        loadDummyWeather()
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        switch status {
        case .authorizedWhenInUse, .authorizedAlways:
            locationManager.requestLocation()
        case .denied, .restricted:
            locationError = "位置情報の利用が許可されていません"
            loadDummyWeather()
        default:
            break
        }
    }
    
    private func fetchWeatherForLocation(_ location: CLLocation) {
        loadDummyWeather()
    }
    
    private func loadDummyWeather() {
        DispatchQueue.main.async {
            self.weatherInfo = WeatherInfo(
                temperature: 22.0,
                condition: "曇り",
                description: "雲が多いですが、雨の心配はありません",
                isRainy: false,
                humidity: 65
            )
        }
    }
}