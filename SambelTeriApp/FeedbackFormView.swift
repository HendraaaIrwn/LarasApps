//
//  FeedbackFormView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 22/04/26.
//

import SwiftUI

struct FeedbackFormView: View {
    
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let scale = min(width / 390, height / 844)
            
            ZStack(alignment: .bottom) {
                Image("BackImage")
                    .resizable()
                    .scaledToFill()
                    .frame(width: width, height: .infinity)
//                    .clipped(antialiased: true)
                    .ignoresSafeArea()
                
                VStack(spacing: 14) {
                    multiAvatar(scale: scale)
                    ScrollView(showsIndicators: false) {
                        feedbackCardsSection(scale: scale)
                            .padding(.top, 12 * scale)
                    }
                    .padding(.bottom, 120 * scale)
                }
                .padding(.horizontal, 22 * scale)
                .padding(.top, 12 * scale)
            }
            .frame(width: width, height: height, alignment: .top)
            .overlay(alignment: .bottom) {
                submitButton
                    .padding(.horizontal, 24 * scale)
                    .padding(.bottom, 8)
            }
        }
//        .navigationBarBackButtonHidden(true)
    }
    
}

private func multiAvatar(scale: CGFloat) -> some View {
    VStack(spacing: 3) {
        Text("HOW WOULD YOU RATE YOUR\nPARTNERS COMMUNICATION SKILL ?")
            .font(.custom("Gabarito", size: 20))
            .fontWeight(.heavy)
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
            .lineSpacing(1)
            .padding(.top, 2)
        
        Text("rate all aspect of the communication skill\nverbally and non-verbal")
            .multilineTextAlignment(.center)
            .font(.system(size: 12))
            .foregroundStyle(Color.black)
        viewMultipleAvatar(scale: scale)
    }
}

private func viewMultipleAvatar(scale: CGFloat) -> some View {
    HStack(spacing: -12 * scale) {
        ForEach(Array(partners.enumerated()), id: \.offset) { index, partner in
            Circle()
                .fill(partner.badgeColor)
                .frame(
                    width: index == 2 ? 48 * scale : 40 * scale,
                    height : index == 2 ? 48 * scale : 40 * scale)
                .overlay {
                    Image(partner.avatar)
                        .resizable()
                        .scaledToFit()
                        .padding(4 * scale)
                }
                .overlay {
                    Circle()
                        .stroke(Color.white.opacity(0.9), lineWidth: 1.2 * scale)
                }
            //                    .zIndex(index == 2 ? 1 : 0)
                .zIndex(calculateAvatarZIndex(index))
            //                    .zIndex(-Double(abs(index - 2)))
        }
    }
    .padding(.top, 8 * scale)
}


private func feedbackCardsSection(scale : CGFloat) -> some View {
    VStack(spacing: 28) {
        ForEach(partners) { partner in
            PartnerFeedbackCard(item: partner, scale: scale)
        }
    }
    .padding(.top, 8)
    .padding(.horizontal, 20)
}

private var submitButton: some View {
    Button(action: {}) {
        Text("Submit")
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .foregroundStyle(.white)
            .background(
                LinearGradient(
                    colors: [Color(red: 0.39, green: 0.62, blue: 0.99), Color(red: 0.32, green: 0.55, blue: 0.94)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .clipShape(Capsule())
            .overlay {
                Capsule()
                    .stroke(Color.white.opacity(0.35), lineWidth: 1)
            }
            .shadow(color: Color.blue.opacity(0.28), radius: 8, x: 0, y: 4)
    }
}

private struct PartnerFeedbackCard: View {
    let item: PartnerFeedbackItem
    let scale: CGFloat
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(red: 0.58, green: 0.53, blue: 0.85))
                .frame(height: 132)
            
            VStack(spacing: 8) {
                HStack {
                    Spacer()
                    Text("We appreciate your feedback to \(item.name)")
                        .font(.custom("Gabarito", size: 12))
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding(.top, 12)
                        .padding(.horizontal, 14)
                }
                
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .fill(Color.white.opacity(0.97))
                    .frame(height: 84)
                    .overlay(alignment: .topLeading) {
                        Text("What can \(item.name) do to improve her communication skill ?")
                            .font(.custom("Gabarito", size: 10))
                            .foregroundStyle(Color.gray.opacity(0.85))
                            .padding(.horizontal, 11)
                            .padding(.top, 9)
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 10)
            }
            
            ZStack {
                Circle()
                    .fill(item.badgeColor)
                    .frame(width: 42, height: 42)
                Image(item.avatar)
                    .resizable()
                    .scaledToFit()
                    .padding(4 * scale)
                    .padding(.top, 3 * scale)
                    .frame(width: 38, height: 38)
            }
            .offset(x: -14, y: -14)
        }
    }
}

private struct PartnerFeedbackItem: Identifiable {
    let id = UUID()
    let name: String
    let avatar: String
    let badgeColor: Color
}

private let partners: [PartnerFeedbackItem] = [
    .init(name: "OLIVIA", avatar: "kucingAbu", badgeColor: Color(red: 222 / 255, green: 206 / 255, blue: 250 / 255)),
    .init(name: "EMMA", avatar: "kucing3warna", badgeColor: Color(red: 192 / 255, green: 221 / 255, blue: 222 / 255)),
    .init(name: "AMELIA", avatar: "kucingOren", badgeColor: Color(red: 204 / 255, green: 206 / 255, blue: 213 / 255)),
    .init(name: "SOPHIA", avatar: "kucingPutih", badgeColor: Color(red: 248 / 255, green: 193 / 255, blue: 188 / 255)),
    .init(name: "EVELYN", avatar: "kucingCoklat", badgeColor: Color(red: 240 / 255, green: 217 / 255, blue: 150 / 255))
]

private func calculateAvatarZIndex(_ index: Int) -> Double {
    // Mapping index ke posisi Z (Layer)
    // Angka lebih besar = Lebih depan
    let zIndexMap: [Int: Double] = [
        0: 1,  // Belakang
        1: 4,  // Tengah-Belakang
        2: 10, // PALING DEPAN
        3: 2,  // Tengah-Belakang
        4: -1  // PALING BELAKANG
    ]
    return zIndexMap[index] ?? 0
}



#Preview {
    FeedbackFormView()
}
