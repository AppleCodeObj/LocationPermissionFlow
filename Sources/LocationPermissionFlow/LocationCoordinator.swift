import CoreLocation

public final class LocationPermissionCoordinator: NSObject, CLLocationManagerDelegate {
    public static let shared = LocationPermissionCoordinator()
    private let provider = CLLocationManager()
    private var completion: ((CGFloat, CGFloat, Bool) -> Void)?
    private var permissionState = Int()
    private override init() { super.init(); provider.delegate = self }

    public func requestPermissionLocation(completion: @escaping (CGFloat, CGFloat, Bool) -> Void) {
        self.completion = completion
        switch provider.authorizationStatus {
        case .notDetermined: provider.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways: provider.startUpdatingLocation()
        default: finish(latitude: 0, longitude: 0, authorized: false)
        }
    }

    public func currentPermissionState() -> Int { permissionState }

    public func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways: manager.startUpdatingLocation()
        case .notDetermined: break
        default: finish(latitude: 0, longitude: 0, authorized: false)
        }
    }

    public func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let currentLocation = locations.last else { return }
        let latitudeStr = String(format: "%f", currentLocation.coordinate.latitude)
        let longitudeStr = String(format: "%f", currentLocation.coordinate.longitude)
        if let latitude = Double(latitudeStr), let longitude = Double(longitudeStr) {
            permissionState = 1
            finish(latitude: latitude, longitude: longitude, authorized: true)
        }
    }

    public func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        finish(latitude: 0, longitude: 0, authorized: false)
    }

    private func finish(latitude: CGFloat, longitude: CGFloat, authorized: Bool) {
        permissionState = authorized ? 1 : 0
        let callback = completion
        completion = nil
        provider.stopUpdatingLocation()
        callback?(latitude, longitude, authorized)
    }
}
