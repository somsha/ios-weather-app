//
//  ContentView.swift
//  WeatherApp
//
//  Created by Somayeh Shakhali on 2024-01-24.
//

import SwiftUI
import WidgetKit

struct ContentView: View {

    var body: some View {
        NavigationStack{
            HStack{
                WeatherView()
                    .navigationTitle(" WeatherAPP ")
            }
        }
    }
    
}

#Preview {
    ContentView()
}
