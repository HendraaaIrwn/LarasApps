//
//  CameraOptionView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 21/04/26.
//

import SwiftUI

struct CameraOptionView: View {
    @Binding var isPresented: Bool
    @Binding var isCameraOn: Bool

    var title: String = "Join the discussion group"
    var message: String = "Do you prefer to talk with camera on?"
    var onJoin: (Bool) -> Void = { _ in }

    var body: some View {
        VStack(alignment: .center) {
            joinDescription
            Spacer()
            VStack(alignment: .center, spacing: -8) {
                cameraToggleButton
                joinButton
            }
            .padding(.bottom, 16)
        }
        .frame(width: 280, height: 260)
        .glassEffect(.regular.tint(.white).interactive(), in: .rect(cornerRadius: 34))
        .shadow(radius: 4)
    }

    private var cameraToggleButton: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                isCameraOn.toggle()
            }
        } label: {
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(.tertiary)
                    .glassEffect(.regular.interactive(), in: .rect(cornerRadius: 32))
                    .frame(maxWidth: .infinity, maxHeight: 48)

                Capsule()
                    .fill(cameraTint)
                    .glassEffect(.regular.tint(cameraTint).interactive(), in: .rect(cornerRadius: 32))
                    .frame(width: 120, height: 48)
                    .offset(x: isCameraOn ? 0 : 120)

                HStack(spacing: 0) {
                    cameraStateLabel(
                        icon: "video.fill",
                        isSelected: isCameraOn
                    )
                    cameraStateLabel(
                        icon: "video.slash.fill",
                        isSelected: !isCameraOn
                    )
                }
            }
            .padding(.horizontal, 20)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Toggle camera")
        .accessibilityValue(isCameraOn ? "Camera On" : "Camera Off")
    }

    private var cameraTint: Color {
        isCameraOn ? .confirmButton : .cancelButton
    }

    private func cameraStateLabel(icon: String, isSelected: Bool) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
        }
        .font(.headline)
        .foregroundStyle(isSelected ? .white : .black.opacity(0.7))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var joinDescription: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title3)
                .bold()
                .foregroundColor(.black)
            Text(message)
                .font(.title3)
                .foregroundStyle(.black.opacity(0.7))
        }
        .padding(.horizontal, 20 )
        .padding(.top, 16)
        .frame(width: 280, alignment: .leading)
    }

    private var joinButton: some View {
        Button {
            onJoin(isCameraOn)
            withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) {
                isPresented = false
            }
        } label: {
            Text("Join Now")
                .font(.body)
//                .fontWeight(.semibold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, maxHeight: 32)
        }
        .padding(.horizontal, 20)
        .buttonStyle(.glassProminent)
        .tint(.confirmButton)
    }
}

#Preview {
    @Previewable @State var isPresented = true
    @Previewable @State var isCameraOn = true

    ZStack {
        Image("BackImage")
            .ignoresSafeArea()

        if isPresented {
            Color.black.opacity(0.2)
                .ignoresSafeArea()

            CameraOptionView(
                isPresented: $isPresented,
                isCameraOn: $isCameraOn,
                onJoin: { _ in }
            )
        }
    }
}
