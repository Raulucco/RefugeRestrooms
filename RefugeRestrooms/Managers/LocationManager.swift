//
//  LocationManager.swift
//  RefugeRestrooms
//
//  Created by Raul CM on 24.08.2025.
//

import Foundation
import MapKit
import Observation

enum LocationManagerError: LocalizedError {
    case authorizationDenied
    case authorizationRestricted
    case locationServicesDisabled
    case unknownLocation
    case accessDenied
    case operationFailed
    case locationUnknown
     case denied
     case network
     case headingFailure
     case regionMonitoringDenied
     case regionMonitoringFailure
     case deferredFailed
     case deferredNotActive
     case deferredAccuracyTooLow
     case deferredDistanceFiltered
     case deferredCanceled
     case rangedForcing
     case rangedAccuracyTooLow
    
    case unknownError(errorCode: Int)
    
    var errorDescription: String? {
        switch self {
        case .authorizationDenied:
            return "Location access is denied."
        case .authorizationRestricted:
            return "Location access is restricted."
        case .locationServicesDisabled:
            return "Location services are disabled."
        case .unknownLocation:
            return "Unknown location."
        case .accessDenied:
            return "Access denied."

        case .operationFailed:
            return "Operation failed."

        case .locationUnknown:
            return "The location could not be determined. Please try again."
        case .denied:
            return "Location services access was denied by the user. Please enable it in Settings."
        case .network:
            return "The network connection was lost or is not available."
        case .headingFailure:
            return "The device was unable to determine the current heading."
        case .regionMonitoringDenied:
            return "Region monitoring access was denied. Please check your app's permissions."
        case .regionMonitoringFailure:
            return "A region monitoring request failed. Please ensure the region is valid."
        case .deferredFailed:
            return "A deferred location update request failed unexpectedly."
        case .deferredNotActive:
            return "Deferred location updates are not currently active."
        case .deferredAccuracyTooLow:
            return "The requested accuracy for deferred updates is not supported."
        case .deferredDistanceFiltered:
            return "The deferred update request was rejected due to distance filtering."
        case .deferredCanceled:
            return "The deferred location update request was canceled."
        case .rangedForcing:
            return "Beacon ranging is being forced and may not be reliable."
        case .rangedAccuracyTooLow:
            return "The ranging accuracy is too low for this request."
        case .unknownError(let code):
            return "An unknown Core Location error occurred with code \(code)."

        @unknown default:
            return "Unknown error."
        }
    }
    
}

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    let manager = CLLocationManager()
    
    static let shared = LocationManager()
    var region: MKCoordinateRegion = MKCoordinateRegion()
    var error: LocationManagerError? = nil
    
    private override init() {
        super.init()
        self.manager.delegate = self
    }
}

extension LocationManager {
    func requestWhenInUseAuthorization() {
        self.manager.requestWhenInUseAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        locations.last.map {
            region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: $0.coordinate.latitude, longitude: $0.coordinate.longitude), span: .init(latitudeDelta: 0.03, longitudeDelta: 0.03))
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Error: \(error)")
        
        if let clError = error as? CLError, clError.code == .denied {
            switch clError.code {
            case .denied:
                self.error = .denied
            case .network:
                self.error = .network
            case .locationUnknown:
                self.error = .locationUnknown
            case .headingFailure:
                self.error = .headingFailure
            case .regionMonitoringDenied:
                self.error = .regionMonitoringDenied
            case .regionMonitoringFailure:
                self.error = .regionMonitoringFailure
            case .deferredFailed:
                self.error = .deferredFailed
            case .deferredAccuracyTooLow:
                self.error = .deferredAccuracyTooLow
            case .deferredDistanceFiltered:
                self.error = .deferredDistanceFiltered
            case .deferredCanceled:
                self.error = .deferredCanceled

            case .regionMonitoringSetupDelayed, .regionMonitoringResponseDelayed, .geocodeFoundNoResult, .geocodeFoundPartialResult, .geocodeCanceled, .deferredNotUpdatingLocation, .rangingUnavailable, .rangingFailure, .promptDeclined, .historicalLocationError:
                self.error = .unknownError(errorCode: clError.code.rawValue)
            @unknown default:
                print(clError.localizedDescription)
                self.error = .unknownError(errorCode: clError.code.rawValue)
            }
        }
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
            break
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
            break
        case .denied:
            error = .authorizationDenied
            break
        case .restricted:
            error = .authorizationRestricted
            break
        @unknown default:
            break
        }
    }
}
