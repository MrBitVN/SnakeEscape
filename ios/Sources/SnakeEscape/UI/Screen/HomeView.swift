import SwiftUI

public struct HomeView: View {
    public let currentLevel: Int
    public let highestUnlockedLevel: Int
    public let coins: Int
    public let playerName: String
    public let gameMode: GameMode
    public let colors: GameColorScheme
    public let strings: AppStrings
    public let onPlayClick: () -> Void
    public let onOpenLeaderboard: () -> Void
    public let onOpenShop: () -> Void
    public let onOpenSettings: () -> Void
    public let onClaimFreeCoins: () -> Void
    public let onToggleGameMode: () -> Void

    @State private var pulseScale: CGFloat = 1.0

    public var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.345, green: 0.11, blue: 0.529),
                    Color(red: 0.42, green: 0.129, blue: 0.659),
                    Color(red: 0.298, green: 0.114, blue: 0.584)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // TOP BAR
                HStack {
                    Button(action: onOpenShop) {
                        HStack(spacing: 6) {
                            Text("🪙")
                                .font(.system(size: 18))
                            Text("\(coins)")
                                .font(.system(size: 15, weight: .black))
                                .foregroundColor(.white)
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 16))
                                .foregroundColor(Color(red: 0.13, green: 0.77, blue: 0.37))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color(red: 0.118, green: 0.063, blue: 0.208).opacity(0.85))
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color(red: 0.494, green: 0.133, blue: 0.808), lineWidth: 1.5)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                    }

                    Spacer()

                    if !playerName.isEmpty {
                        Text("@\(playerName)")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(red: 0.867, green: 0.839, blue: 0.996))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.black.opacity(0.25))
                            .clipShape(Capsule())
                    }

                    Spacer()

                    Button(action: onOpenSettings) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                            .frame(width: 42, height: 42)
                            .background(Color(red: 0.118, green: 0.063, blue: 0.208).opacity(0.85))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color(red: 0.494, green: 0.133, blue: 0.808), lineWidth: 1.5)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)

                // TITLE + MODE TOGGLE
                VStack(spacing: 10) {
                    Text(strings.appName.uppercased())
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.35), radius: 6, y: 3)

                    Button(action: onToggleGameMode) {
                        HStack(spacing: 8) {
                            Image(systemName: gameMode == .challenge ? "flame.fill" : "sparkles")
                                .foregroundColor(gameMode == .challenge ? Color(red: 0.98, green: 0.45, blue: 0.09) : Color(red: 0.29, green: 0.87, blue: 0.5))
                            Text(gameMode == .challenge ? strings.challengeMode : strings.campaignMode)
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                            Image(systemName: "arrow.triangle.2.circlepath")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.75))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            gameMode == .challenge
                            ? Color(red: 0.6, green: 0.1, blue: 0.1).opacity(0.65)
                            : Color(red: 0.15, green: 0.08, blue: 0.3).opacity(0.75)
                        )
                        .overlay(
                            Capsule()
                                .stroke(gameMode == .challenge ? Color.orange : Color.purple.opacity(0.8), lineWidth: 1.5)
                        )
                        .clipShape(Capsule())
                    }
                }
                .padding(.top, 4)

                // LEVEL PROGRESSION PATH
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        ForEach((1...15).reversed(), id: \.self) { level in
                            let isUnlocked = level <= highestUnlockedLevel
                            let isCurrent = level == 1

                            ZStack {
                                if isCurrent {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color(red: 0.29, green: 0.87, blue: 0.5), Color(red: 0.09, green: 0.64, blue: 0.29)],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                        .frame(width: 68, height: 68)
                                        .overlay(
                                            Circle().stroke(Color.white.opacity(0.8), lineWidth: 3)
                                        )
                                        .shadow(color: Color.green.opacity(0.5), radius: 10)
                                        .scaleEffect(pulseScale)
                                        .onAppear {
                                            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                                                pulseScale = 1.08
                                            }
                                        }

                                    Text("\(level)")
                                        .font(.system(size: 24, weight: .black))
                                        .foregroundColor(.white)
                                } else {
                                    Circle()
                                        .fill(isUnlocked ? Color(red: 0.38, green: 0.2, blue: 0.62) : Color(red: 0.2, green: 0.1, blue: 0.35))
                                        .frame(width: 54, height: 54)
                                        .overlay(
                                            Circle().stroke(Color.white.opacity(isUnlocked ? 0.45 : 0.18), lineWidth: 2)
                                        )

                                    if isUnlocked {
                                        Text("\(level)")
                                            .font(.system(size: 18, weight: .bold))
                                            .foregroundColor(.white)
                                    } else {
                                        Image(systemName: "lock.fill")
                                            .font(.system(size: 16))
                                            .foregroundColor(.white.opacity(0.45))
                                    }
                                }
                            }
                            .onTapGesture {
                                if isCurrent {
                                    onPlayClick()
                                }
                            }
                        }
                    }
                    .padding(.vertical, 20)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                // FREE COINS BANNER + PLAY BUTTON
                VStack(spacing: 10) {
                    Button(action: onClaimFreeCoins) {
                        HStack(spacing: 6) {
                            Text("🎁")
                            Text("\(strings.freeCoins) (+50 🪙)")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(Color(red: 0.06, green: 0.73, blue: 0.51).opacity(0.35))
                        .overlay(Capsule().stroke(Color(red: 0.06, green: 0.73, blue: 0.51), lineWidth: 1))
                        .clipShape(Capsule())
                    }

                    Button(action: onPlayClick) {
                        Text("\(strings.levelPrefix) 1")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)
                            .tracking(1)
                            .frame(maxWidth: .infinity)
                            .frame(height: 62)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.29, green: 0.87, blue: 0.50),
                                        Color(red: 0.13, green: 0.77, blue: 0.37),
                                        Color(red: 0.09, green: 0.64, blue: 0.29)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 22)
                                    .stroke(Color(red: 0.53, green: 0.94, blue: 0.67), lineWidth: 2.5)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 22))
                            .shadow(color: .black.opacity(0.35), radius: 10, y: 5)
                    }
                    .padding(.horizontal, 36)
                }
                .padding(.bottom, 12)

                // BOTTOM NAVIGATION BAR (3 Tabs: Leaderboard | Home | Shop)
                HStack {
                    Spacer()
                    HomeTabItem(icon: "trophy.fill", label: strings.leaderboard, isSelected: false, action: onOpenLeaderboard)
                    Spacer()
                    HomeTabItem(icon: "house.fill", label: strings.home, isSelected: true, action: {})
                    Spacer()
                    HomeTabItem(icon: "cart.fill", label: strings.shop, isSelected: false, action: onOpenShop)
                    Spacer()
                }
                .padding(.vertical, 10)
                .background(Color(red: 0.231, green: 0.082, blue: 0.412))
            }
        }
    }
}

private struct HomeTabItem: View {
    let icon: String
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(isSelected ? .white : Color(red: 0.867, green: 0.839, blue: 0.996).opacity(0.6))
                    .frame(width: 40, height: 36)
                    .background(isSelected ? Color(red: 0.42, green: 0.129, blue: 0.659) : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Text(label)
                    .font(.system(size: 11, weight: isSelected ? .bold : .medium))
                    .foregroundColor(isSelected ? .white : Color(red: 0.867, green: 0.839, blue: 0.996).opacity(0.6))
            }
        }
    }
}
