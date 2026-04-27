//
//  WaitingRoomView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 22/04/26.
//

import SwiftUI


struct WaitingRoomView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToVideoConf = false

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let safeTop = geometry.safeAreaInsets.top
            let safeBottom = geometry.safeAreaInsets.bottom
            let scale = min(width / 390, height / 844)

            ZStack {
                Image("BackImage")
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    titleView(scale: scale)
                        .padding(.top, 8 * scale)

                    progressSection(scale: scale)
                        .padding(.top, 48 * scale)

                    estimatedTimeSection(scale: scale)
                        .padding(.top, 8 * scale)

                    tipsCard(scale: scale)
                        .padding(.top, 32 * scale)
                        .padding(.horizontal, 26 * scale)

                    Spacer()

                    cancelButton(scale: scale) {
                        dismiss()
                    }
                        .padding(.top, 20 * scale)
                        .padding(.horizontal, 74 * scale)
                        .padding(.bottom, safeTop)

                    Spacer(minLength: max(14 * scale, safeBottom + (8 * scale)))
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    navigateToVideoConf = true
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.right")
                    }
                    .font(.body.weight(.semibold))
                }
            }
        }
        .navigationDestination(isPresented: $navigateToVideoConf) {
            VideoConfView()
        }
    }
}

private func titleView(scale: CGFloat) -> some View {
    Text("WE WILL FIND PLEASANT\nPARTNERS FOR YOU !")
        .multilineTextAlignment(.center)
        .font(.custom("Gabarito", size: 32 * scale))
        .fontWeight(.heavy)
        .foregroundStyle(.black)
        .lineSpacing(2 * scale)
        .minimumScaleFactor(0.9)
        .padding(.horizontal, 24 * scale)
}

private func progressSection(scale: CGFloat) -> some View {
    let ringSize = 220 * scale
    let ringLine = 24 * scale
    let progressValue: CGFloat = 0.72
    
    return VStack(spacing: 10 * scale) {
        ZStack {
            Circle()
                .fill(Color("avatarBackground"))
                .frame(width: ringSize * 0.92, height: ringSize * 0.92)
            Image("passiveCat")
                .resizable()
                .scaledToFit()
                .frame(width: ringSize * 0.96, height: ringSize * 0.96)
                .padding(.top, ringSize * 0.3)
                .clipShape(Circle())
            Circle()
            //                    .trim(from: 0.08, to: 0.92)
                .stroke(
                    Color("progressWaiting"),
                    style: StrokeStyle(lineWidth: ringLine, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            
            Circle()
                .trim(from: 0.08, to: 0.08 + (progressValue * 0.84))
                .stroke(
                    Color("progressRunning"),
                    style: StrokeStyle(lineWidth: ringLine, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            
            
            
            
        }
        .frame(width: ringSize, height: ringSize)
        
        HStack(spacing: -12 * scale) {
            ForEach(Array(queueAvatars.enumerated()), id: \.offset) { index, avatar in
                Circle()
                    .fill(avatarBackground(index: index))
                    .frame(
                        width: index == 2 ? 48 * scale : 40 * scale,
                        height : index == 2 ? 48 * scale : 40 * scale)
                //
                //                            width: 28 * scale, height: 28 * scale)
                    .overlay {
                        Image(avatar)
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
        .padding(.top, 16 * scale)
    }
}

private func estimatedTimeSection(scale: CGFloat) -> some View {
    VStack(spacing: -2 * scale) {
        Text("Estimated Time")
            .font(.system(size: 16 * scale, weight: .medium))
            .foregroundStyle(.black)
        
        Text("01.30")
//            .font(.system(size: 24 * scale, weight: .black))
            .font(.custom("Gabarito", size: 48 * scale))
            .fontWeight(.bold)
            .foregroundStyle(Color(red: 66 / 255, green: 53 / 255, blue: 142 / 255))
    }
}

private func tipsCard(scale: CGFloat) -> some View {
    VStack(spacing: 0) {
        HStack {
            Text("PRO TIPS !")
                .font(.custom("Gabarito", size: 16 * scale))
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .padding(.leading, 14 * scale)
            
            Spacer()
            
            Image(systemName: "info.circle.fill")
                .font(.system(size: 20 * scale, weight: .semibold))
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 14 * scale)
        .frame(height: 42 * scale)
        .background(Color(red: 71 / 255, green: 114 / 255, blue: 213 / 255))
        
        ScrollView(showsIndicators: true) {
            VStack(alignment: .leading, spacing: 6 * scale) {
                tipText(
                    "Tunjukkan bahwa kamu mendengar peserta lain\ndengan menanggapi poin mereka",
                    scale: scale
                )
                tipText(
                    "Sampaikan opini dengan sopan tanpa terkesan\nmenggurui",
                    scale: scale
                )
                tipText(
                    "Jaga intonasi, tempo, dan kontak mata ke\nkamera",
                    scale: scale
                )
                tipText(
                    "Hindari jawaban terlalu panjang atau melebar",
                    scale: scale
                )
                tipText(
                    "Tutup pendapat dengan kalimat yang tegas dan mudah diingat",
                    scale: scale
                )
                tipText(
                    "kaitkan jawaban dengan konteks wanita karir di Indonesia",
                    scale: scale
                )
                
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 28 * scale)
            .padding(.top, 14 * scale)
            .padding(.bottom, 12 * scale)
        }
        .frame(height: 174 * scale)
        .background(Color(red: 208 / 255, green: 223 / 255, blue: 245 / 255).opacity(0.95))
    }
    .clipShape(RoundedRectangle(cornerRadius: 32 * scale, style: .continuous))
}


private func cancelButton(scale: CGFloat, onCancel: @escaping () -> Void) -> some View {
    Button(action: onCancel) {
        Text("Cancel")
            .font(.system(size: 18 * scale, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52 * scale)
            .background(Color("cancelButton"))
            .clipShape(Capsule())
    }
    .buttonStyle(.plain)
}


private func tipText(_ text: String, scale: CGFloat) -> some View {
    HStack(alignment: .top, spacing: 6 * scale) {
        Text("•")
            .font(.system(size: 14 * scale, weight: .bold))
            .foregroundStyle(.black.opacity(0.72))
            .padding(.top, 2 * scale)
        
        Text(text)
            .font(.system(size: 14 * scale))
            .foregroundStyle(.black.opacity(0.74))
            .fixedSize(horizontal: false, vertical: true)
    }
}

private func avatarBackground(index: Int) -> Color {
    let colors: [Color] = [
        Color(red: 222 / 255, green: 206 / 255, blue: 250 / 255),
        Color(red: 192 / 255, green: 221 / 255, blue: 222 / 255),
        Color(red: 204 / 255, green: 206 / 255, blue: 213 / 255),
        Color(red: 248 / 255, green: 193 / 255, blue: 188 / 255),
        Color(red: 240 / 255, green: 217 / 255, blue: 150 / 255)
    ]
    return colors[index % colors.count]
}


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


private let queueAvatars: [String] = [
    "kucingAbu",
    "kucing3warna",
    "kucingOren",
    "kucingPutih",
    "kucingCoklat"]

#Preview {
    WaitingRoomView()
}
