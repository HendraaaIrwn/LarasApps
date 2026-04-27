//
//  TopicView.swift
//  SambelTeriApp
//
//  Created by Hendra Irawan on 21/04/26.
//

import SwiftUI

struct TopicView: View {
    @State private var isCameraPopupPresented = false
    @State private var isCameraOn = true
    @State private var navigateToWaitingRoom = false

    var body: some View {
        ZStack {
            Image("BackImage")
                .ignoresSafeArea()
            BackgroundCard

            ScrollView {
                VStack {
                    VStack(spacing: 18) {
                        TopicCardExpand() {
                            topicExpandContent {
                                withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) {
                                    isCameraPopupPresented = true
                                }
                            }
                        }
                        ForEach(topicItems) { topic in
                            topicCard(topic)
                        }
                    }
                    .offset(y: 54)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 764)
            .clipShape(RoundedRectangle(cornerRadius: 80))
            .offset(y: 50)

            VStack {
                userNameText
                Spacer()
            }
            .padding(.vertical, 30)

            if isCameraPopupPresented {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .transition(.opacity)

                CameraOptionView(
                    isPresented: $isCameraPopupPresented,
                    isCameraOn: $isCameraOn,
                    onJoin: { _ in
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                            navigateToWaitingRoom = true
                        }
                    }
                )
                .transition(.asymmetric(
                    insertion: .scale(scale: 0.92).combined(with: .opacity),
                    removal: .scale(scale: 0.98).combined(with: .opacity)
                ))
            }
        }
        .animation(.spring(response: 0.32, dampingFraction: 0.86), value: isCameraPopupPresented)
        .navigationDestination(isPresented: $navigateToWaitingRoom) {
            WaitingRoomView()
        }
    }
}


private var BackgroundCard: some View {
    RoundedRectangle(cornerRadius: 80)
        .fill(Color.white)
        .frame(maxWidth: .infinity, maxHeight: 745)
        .offset(y: 50)
}



private var userNameText: some View {
    HStack {
        Text("Hi, SARAH ! 👋")
            .font(.title)
            .foregroundColor(.black)
            .fontWeight(.bold)
            .padding(.top, 32)
        Image("passiveCat")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 110, height: 110)
            .offset(x: 28, y: 34)
    }
    .frame(maxWidth: .infinity, maxHeight: 150, alignment: .topLeading)
    .padding(.leading, 24)
    .offset(y: -16)
}

private func topicExpandContent(onDiscussTap: @escaping () -> Void) -> some View {
    VStack(alignment: .leading, spacing: 16) {
        VStack(alignment: .leading, spacing: 4) {
            Text("""
            What if we have a partner who doesn't support
            our career?
            """)
            .font(.title2)
            .fontWeight(.bold)
            .foregroundColor(.black)

            Text("10.00 - 11.00 AM")
                .font(.body)
                .foregroundColor(.gray)
                .fontWeight(.semibold)
        }

        HStack {
            Text("Today in 1 h")
                .font(.body)
                .foregroundColor(.black)
                .fontWeight(.semibold)
            Spacer()
            Button(action: onDiscussTap) {
                HStack(spacing: 4) {
                    Text("Get Discuss Now")
                        .fontWeight(.semibold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                    Image(systemName: "chevron.right")
                }
            }
            .buttonStyle(.glassProminent)
            .tint(.black)
        }
    }
    .padding(.horizontal, 8)
}

private func topicCollapseContent(title: String, time: String) -> some View {
    HStack(spacing: 4) {
        Text(title)
            .font(.system(size: 18))
            .fontWeight(.bold)
            .foregroundColor(.black)
        Spacer()
        VStack(alignment: .center, spacing: -4) {
            Text("Arriving in")
                .font(.caption2)
                .foregroundColor(.black)
                .fontWeight(.semibold)
            Text(time)
                .font(.system(size: 40))
                .foregroundColor(.black)
                .fontWeight(.bold)
        }
        .frame(width: 78, height: 78)
        .glassEffect(in: .rect(cornerRadius: 28))
    }
    .padding(.leading, 16)
    .padding(.trailing, 4)
}

@ViewBuilder
private func topicCard(_ topic: TopicItem) -> some View {
    TopicCardCollapse(gradient: topic.gradient) {
        topicCollapseContent(title: topic.title, time: topic.time)
    }
}

private struct TopicItem: Identifiable {
    let title: String
    let time: String
    let gradient: LinearGradient

    var id: String { title }
}

private let topicItems = [
    TopicItem(
        title: "How did you deal with\ngender discrimination\nat work?",
        time: "2 h",
        gradient: TopicGradient2
    ),
    TopicItem(
        title: "What makes you feel\nunsupported in your\ncareer?",
        time: "3 h",
        gradient: TopicGradient3
    ),
    TopicItem(
        title: "How do you set\nboundaries with your\npartner?",
        time: "4 h",
        gradient: TopicGradient4
    ),
    TopicItem(
        title: "When did you feel\nmost confident at work?",
        time: "5 h",
        gradient: TopicGradient5
    ),
    TopicItem(
        title: "What is the most\nimportant skill you\nhave ever acquired?",
        time: "6 h",
        gradient: TopicGradient1
    ),
    TopicItem(
        title: "What are challenges \nfaced by women in leadership positions?",
        time: "7 h",
        gradient: TopicGradient2
    ),
    TopicItem(
        title: "What challenges have you faced as a woman in a male-dominated field?",
        time: "8 h",
        gradient: TopicGradient3
    )
]


#Preview {
    TopicView()
}
