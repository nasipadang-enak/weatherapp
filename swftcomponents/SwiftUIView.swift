//
//  SwiftUIView.swift
//  swftcomponents
//
//  Created by Rafli Ramadhan on 30/07/26.
//

import SwiftUI

struct SwiftUIView: View {
    var body: some View {
        
        ZStack{
            
            LinearGradient(colors: [.blue, Color("LightBlue")], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            ScrollView{
                VStack{
                    MainLocation(MainLocationView: "Sukabumi", DetailMainLocationView: "West Java, Indonesia")
                    
                    MainDegre(NumberDegre: 53)
                    
                    VStack(alignment:.center){
                        HStack{
                            Text("Current Weather: ")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(.white)
                            
                            Spacer()
                               
                        }
                        .padding()
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack(spacing: 24){
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                                ContentWeather(DayContentWeather: "SUN", ImageContentWeather: "cloud.sun.fill", DegreContentWeather: 39)
                                
                            }
                            .symbolRenderingMode(.multicolor)
                            .foregroundStyle(.white)
                        }
            
                        .padding()

                    }
                    .cardStyle()
                    .padding(.vertical, 8)
                    .padding(.horizontal, 10)
                    
                    VStack(alignment: .leading){
                        HStack{
                            AnotherLocation(AnotherLocationText: "Jakarta", AnotherLocationDetailText: "Indonesia", AnotherLocationWeather: "Mostly Sunny")
                            Spacer()
                            AnotherDegreLocation(AnotherDegreLocationDegre: 83, HighDegre: 87, LowDegre: 23)
                        }
                        .padding()
                    }
                    .cardStyle()
                    .padding(.vertical, 8)
                    .padding(.horizontal, 10)
                }
            }
            
        }
    }
}

#Preview {
    SwiftUIView()
}

struct AnotherLocation: View {
    var AnotherLocationText: String
    var AnotherLocationDetailText: String
    var AnotherLocationWeather: String
    var body: some View {
        VStack(alignment: .leading){
            Text(AnotherLocationText)
                .font(.system(size: 32, weight: .bold, design: .default))
            Text(AnotherLocationDetailText)
            
            Text(AnotherLocationWeather)
                .padding(.top, 28)
        }
    }
}

struct AnotherDegreLocation: View {
    var AnotherDegreLocationDegre: Int
    var HighDegre: Int
    var LowDegre: Int
    var body: some View {
        VStack{
            Text("\(AnotherDegreLocationDegre)°")
                .font(.system(size: 48))
            Spacer()
            HStack(spacing: 12){
                Text("H: \(HighDegre)°")
                Text("L: \(LowDegre)°")
            }
            
        }
    }
}



struct ContentWeather: View {
    var DayContentWeather: String
    var ImageContentWeather: String
    var DegreContentWeather: Int
    var body: some View {
        VStack(spacing:10){
            Text(DayContentWeather)
            Image(systemName: ImageContentWeather)
            Text("\(DegreContentWeather)°")
        }
    }
}

struct MainLocation: View {
    var MainLocationView: String
    var DetailMainLocationView: String
    var body: some View {
        VStack{
            Text(MainLocationView)
                .font(.system(size: 38, weight: .bold, design: .default))
            Text(DetailMainLocationView)
        }
        .padding()
        .foregroundStyle(.white)
    }
}

struct MainDegre: View {
    var NumberDegre: Int
    var body: some View {
        Text("\(NumberDegre)°")
            .font(.system(size: 86, weight: .medium, design: .default))
            .foregroundStyle(.white)
            .padding()
    }
}


struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .fixedSize(horizontal: false, vertical: true)
            .foregroundStyle(.white)
            .background(.ultraThinMaterial)
            .background(.blue.opacity(0.3))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.4), lineWidth: 1)
                )
            .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 10)
            
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
