//
//  FunFactView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 20/04/26.
//

import SwiftUI

private let passiveColor = Color(red: 250 / 255, green: 244 / 255, blue: 237 / 255)

struct FunFactView: View {
    var body: some View {
        VStack(spacing: 16) {
            titleStack
            CharacterCard(){
                funFactStack
            }
            loginButton
            signUpButton
            
        }
//        TabBar()
    }
}

private var titleStack: some View {
    VStack(spacing: 16) {
        Text("Hello, World!")
            .font(.largeTitle)
            .bold()
            .foregroundColor(.blue)
            .lineLimit(nil)
            .multilineTextAlignment(.center)
    }
}

private var funFactStack: some View {
    VStack(spacing: 8) {
        Text("""
         fun fact about me
         i'm a male
         I have 1 wife
         i have 2 kids
         """)
        .multilineTextAlignment(.center)
        
        Image("kucingOren")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 48, height: 48)
    }
}

private var loginButton: some View {
    Button(action: logInTapped) {
        Label("Log In", systemImage: "person.fill")
            .frame(width: 240, height: 32)
    }
    .buttonStyle(.borderedProminent)
    .tint(.blue)
}

private var signUpButton: some View {
    Button(action: signUpTapped) {
        Label("Sign Up", systemImage: "person.crop.circle.fill")
            .frame(width: 268, height: 44)
            .foregroundStyle(.black)
            .background(passiveGradient)
    }
    .clipShape(RoundedRectangle(cornerRadius: 32))
//    .buttonStyle(.borderedProminent)
//    .tint(.blue)
}


private func logInTapped() {
    print("Log In tapped")
}

private func signUpTapped() {
    print("Sign Up tapped")
}


#Preview {
    FunFactView()
}
