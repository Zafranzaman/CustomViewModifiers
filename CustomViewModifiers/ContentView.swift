//
//  ContentView.swift
//  CustomViewModifiers
//
//  Created by Zafran on 07/08/2025.
//

import SwiftUI

struct PrimaryButtonViewModifier : ViewModifier {
    
    let backgroundColor: Color
    let font: Font
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundStyle(.white)
            .frame(height: 55)
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .cornerRadius(10)
            .shadow(radius: 10)
            .padding(.horizontal)
    }
}

extension View {
    
    func defaultButtonStyle(backgroundColor: Color = .blue, font: Font = .subheadline) -> some View {
         modifier(PrimaryButtonViewModifier(backgroundColor: backgroundColor, font: font))
    }
}

struct ContentView: View {
    
    var body: some View {
        VStack(spacing: 10) {
            Text("Hello, world!")
                .defaultButtonStyle(backgroundColor: .blue, font: .headline)
            
            Text("Hello, world!")
                .defaultButtonStyle(backgroundColor: .red)
            
            Text("Hello, world!")
                .defaultButtonStyle(backgroundColor: .green, font: .title)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
