//
//  WeatherData.swift
//  WeatherApp
//
//  Created by Somayeh Shakhali on 2024-01-26.
//
import WidgetKit

struct WeatherData: Decodable {
    var latitude: Double
    var longitude: Double
    var daily: Daily
    var current: Current
    static let appGroupID: String = "group.weather.mystuff"
}

struct Daily: Decodable {
    var time: [String]
    var temperature_2m_max: [Double]
    var temperature_2m_min: [Double]  
}

struct Current: Decodable{
    var temperature_2m: Double
    var time: String
    
}



