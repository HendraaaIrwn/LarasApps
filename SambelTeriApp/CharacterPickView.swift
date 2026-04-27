//
//  SwiftUIView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 20/04/26.
//

import SwiftUI


struct CharacterPickView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Image("BackImage")
//                .resizable()
//                .scaledToFill()
                    .ignoresSafeArea()
                
                VStack(spacing: 18) {
                    CharacterTitle
                    PassiveChar
                    PageControlDots
                    DescriptionText
                    SelectButton
//                Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .padding(.top, 90)
//            .padding(.horizontal, 24)
//            .padding(.bottom, 24)
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

private var CharacterTitle: some View {
    Text("""
         HAND PICK
        YOUR CHARACTER
        """)
    .font(.custom("Gabarito", size: 32))
    .fontWeight(.heavy)
    .multilineTextAlignment(.center)
    .font(.largeTitle)
    .fontWeight(.bold)
    //        .lineSpacing(2)
    //        .padding(.horizontal, 8)
}

private var PassiveChar: some View {
    ZStack {
        CharacterCard(style: passiveGradient) {
            EmptyView()
        }
        
        CharacterCard(style: passAggresGradient) {
            EmptyView()
        }
        .offset(x: 290, y: 30)
        
        CharacterCard(style: aggressiveGradient) {
            EmptyView()
        }
        .offset(x: -290, y: 30)

        VStack(spacing: 8) {
            Image("passiveCat")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 190, height: 250)

            Text("Passive")
                .multilineTextAlignment(.center)
                .fontWeight(.bold)
                .font(.largeTitle)
//                .font(.custom("Gabarito", size: 34))
        }
        .offset(y: -48)
        .padding(.bottom, -20)
    }
    .padding(.top, 64)
}



private var DescriptionText: some View {
    Text("""
        Anda cenderung mengutamakan keinginan
        orang lain dan menjaga kedamaian di atas
        kebutuhan pribadi. Anda lebih memilih untuk
        tidak menyuarakan pendapat atau keluhan
        secara terbuka demi menghindari potensi
        perdebatan atau konfrontasi.
        """)
    .multilineTextAlignment(.center)
    .font(.body)
    .padding(.top, 24)
//    .frame(maxWidth: 320)
//    .padding(.horizontal, 8)
}

private var PageControlDots: some View {
    HStack(spacing: 10) {
        Circle()
            .fill(Color.blue)
            .frame(width: 10, height: 10)

        Circle()
            .fill(Color.blue.opacity(0.45))
            .frame(width: 10, height: 10)

        Circle()
            .fill(Color.blue.opacity(0.45))
            .frame(width: 10, height: 10)
    }
}

private var SelectButton: some View {
    NavigationLink(destination: TabBar()) {
        Text("This is Me")
            .fontWeight(.semibold)
            .frame(width: 184, height: 32)
    }
    .buttonStyle(.borderedProminent)
    .tint(.blue)
    .padding(16)
}


#Preview {
    CharacterPickView()
}
