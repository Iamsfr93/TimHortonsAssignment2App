//
//  SplashScreenView.swift
//  TimHortonsAssignment2App
//
//  Created by Syed Fahad Rasheed on 2026-05-31.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var isActive: Bool = false
    @State private var scale = 0.5
    @State private var opacity: Double = 0.0
    
    var body: some View {
        if isActive {
            ContentView()
        } else {
            ZStack{
                LinearGradient(
                    colors: [Color.red.opacity(0.9), Color.orange.opacity(0.7)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing )
                .ignoresSafeArea()
                
                VStack(spacing: 20){
                    Image(systemName: "cup.and.saucer.fill")
                    .font(.system(size: 90))
                    .foregroundColor(.white)
                    
                    Text("TimHortons")
                        .font(.title)
                        .font(.system(size: 90))
                        .foregroundColor(.white)
                    
                    Text("Coffee on the run")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.9))

                }
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.2)) {
                        scale = 1.0
                        opacity = 1.0

                        // time delay before swithing from spalsh screen to main screen
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
