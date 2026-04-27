//
//  VideoConfView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 22/04/26.
//

import SwiftUI

struct VideoConfView: View {
    @State private var navigateToFeedback = false

    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            content()
                .padding(.top, 88)
        }
        .overlay(alignment: .top) {
            topBar
                .frame(maxWidth: 360)
                .padding(.horizontal, 20)
        }
//        .navigationBarBackButtonHidden(true)
        .statusBarHidden(true)
        .persistentSystemOverlays(.hidden)
        
        .overlay(alignment: .topTrailing) {
            Button {
                navigateToFeedback = true
            } label: {
                Image(systemName: "chevron.right")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.black)
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.7), in: Circle())
            }
            .padding(.top, 64)
            .padding(.trailing, 20)
            .zIndex(1)
        }
        .ignoresSafeArea(edges: .top)
        .navigationDestination(isPresented: $navigateToFeedback) {
            FeedbackFormView()
        }
    }
}


@ViewBuilder
private func content() -> some View {
    VStack(spacing: 4) {
        Text("HOW DID YOU DEAL WITH GENDER\nDISCRIMINATION AT WORK ?")
//                .background(.red)
//            .font(.system(size: 35, weight: .black, design: .rounded))
            .font(.custom("Gabarito", size: 24))
            .fontWeight(.black)
            .foregroundStyle(.black)
            .multilineTextAlignment(.center)
            .minimumScaleFactor(0.6)
            .lineLimit(2)
            .padding(.horizontal, 20)
//                .padding(.top, 4)
            .frame(maxWidth: .infinity)
            .frame(height: 72)
            
//            ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(participants) { participant in
                    ParticipantCardView(participant: participant)
                }
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 12)
//            }

        bottomControls
            .padding(.horizontal, 14)
            .padding(.bottom, 12)
    }
}

private var topBar: some View {
    HStack(spacing: 12) {
        Circle()
            .fill(Color(red: 0.2, green: 0.35, blue: 1.0))
            .frame(width: 44, height: 44)
            .overlay {
                Image(systemName: "timer")
                    .foregroundStyle(.white)
                    .font(.system(size: 20, weight: .bold))
            }

        Spacer(minLength: 0)

        Text("DISCUSSION TIME")
            .font(.custom("Gabarito", size: 14))
            .fontWeight(.bold)
//            .font(.system(size: 14, weight: .semibold, design: .rounded))
            .foregroundStyle(Color(red: 0.94, green: 0.75, blue: 0.28))
            .offset(x: 0, y: 16)

        Spacer(minLength: 0)

        Text("01.30")
            .padding(.vertical, 8)
//            .background(.red)
            .font(.custom("FjallaOne-Regular", size: 48))
            .tracking(-2)
            .foregroundStyle(Color(red: 0.26, green: 0.48, blue: 0.96))
            .minimumScaleFactor(0.7)
    }
//    .background(.cyan)
    .padding(.horizontal, 16)
    .background(Color.black, in: Capsule())
    .padding(.vertical,8)
}

private var bottomControls: some View {
    HStack(spacing: 10) {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(red: 0.55, green: 0.56, blue: 0.6))
                .frame(width: 30, height: 30)
                .overlay {
                    Text("?")
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 2) {
                Text("Some topic tips")
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(.black)

                Text("Ask them about their role in her jobs !")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(.gray)
                    .lineLimit(2)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity)
        .frame(height: 76)
        .background(Color(red: 0.94, green: 0.94, blue: 0.95), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(alignment: .bottomLeading) {
            TriangleCallout()
                .fill(Color(red: 0.94, green: 0.94, blue: 0.95))
                .frame(width: 18, height: 10)
                .offset(x: 24, y: 7)
        }

        Circle()
            .fill(Color(red: 0.22, green: 0.24, blue: 0.28))
            .frame(width: 50, height: 50)
            .overlay {
                Image(systemName: "hand.raised.fill")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
            }

        Circle()
            .fill(Color(red: 0.42, green: 0.62, blue: 0.98))
            .frame(width: 50, height: 50)
            .overlay {
                Image(systemName: "mic.fill")
                    .font(.system(size: 21, weight: .bold))
                    .foregroundStyle(.white)
            }
    }
}



private struct TriangleCallout: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: rect.width * 0.5, y: rect.height))
        path.closeSubpath()
        return path
    }
}

    private struct ParticipantCardView: View {
        let participant: Participant
        
        var body: some View {
            ZStack(alignment: .bottom) {
                Image(participant.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 182)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                
                HStack(spacing: 8) {
                    Text(participant.name)
                        .font(.system(size: 17, weight: .medium, design: .rounded))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .glassEffect(.regular.tint(.gray), in: Capsule())
                    
                    Circle()
                        .fill( participant.isMuted ? Color.black.opacity(0.35) : Color.red.opacity(0.8))
                        .frame(width: 32, height: 32)
                        .overlay {
                            Image(systemName: participant.isMuted ? "mic.slash.fill" : "mic.fill")
                            //                            .padding(.horizontal, 8)
                            //                            .padding(.vertical, 6)
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(.white.opacity(0.9))
                        }
                    //                    .padding(.horizontal, 8)
                    //                    .padding(.vertical, 6)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                .padding(.horizontal, 8)
                .padding(.bottom, 8)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(participant.isCurrentSpeaker ? Color(red: 0.72, green: 0.94, blue: 0.72) : .gray, lineWidth: participant.isCurrentSpeaker ? 6 : 1)
            }
        }
    }

    
private let columns: [GridItem] = [
    GridItem(.flexible(), spacing: 14),
    GridItem(.flexible(), spacing: 14)
]
    
private struct Participant: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let isMuted: Bool
    var isCurrentSpeaker: Bool = false
}

private let participants: [Participant] = [
    Participant(name: "You", imageName: "kucingAbu", isMuted: false, isCurrentSpeaker: true),
    Participant(name: "Olivia", imageName: "kucing3warna", isMuted: true),
    Participant(name: "Emma", imageName: "kucingOren", isMuted: true),
    Participant(name: "Amelia", imageName: "kucingPutih", isMuted: true),
    Participant(name: "Sophia", imageName: "kucingCoklat", isMuted: true),
    Participant(name: "Evelyn", imageName: "kucingUngu", isMuted: true)
]

#Preview {
    VideoConfView()
}
