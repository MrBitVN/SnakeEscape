import SwiftUI

// MARK: - Player Name Registration Dialog
public struct PlayerNameDialogView: View {
    public let initialName: String
    public let isMandatory: Bool
    public let errorMessage: String?
    public let isLoading: Bool
    public let colors: GameColorScheme
    public let strings: AppStrings
    public let onConfirm: (String) -> Void
    public let onDismiss: () -> Void

    @State private var inputName: String = ""

    public init(
        initialName: String,
        isMandatory: Bool,
        errorMessage: String?,
        isLoading: Bool,
        colors: GameColorScheme,
        strings: AppStrings,
        onConfirm: @escaping (String) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.initialName = initialName
        self.isMandatory = isMandatory
        self.errorMessage = errorMessage
        self.isLoading = isLoading
        self.colors = colors
        self.strings = strings
        self.onConfirm = onConfirm
        self.onDismiss = onDismiss
        _inputName = State(initialValue: initialName)
    }

    private var trimmed: String {
        inputName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isValidFormat: Bool {
        trimmed.range(of: "^[a-zA-Z0-9_]{3,16}$", options: .regularExpression) != nil
    }

    private var isTooShort: Bool {
        !trimmed.isEmpty && trimmed.count < 3
    }

    private var hasInvalidChar: Bool {
        !trimmed.isEmpty && trimmed.range(of: "^[a-zA-Z0-9_]*$", options: .regularExpression) == nil
    }

    public var body: some View {
        ZStack {
            Color.black.opacity(0.68)
                .ignoresSafeArea()
                .onTapGesture {
                    if !isMandatory && !isLoading { onDismiss() }
                }

            VStack(spacing: 16) {
                HStack {
                    Text(strings.enterNameTitle)
                        .font(.system(size: 19, weight: .heavy))
                        .foregroundColor(colors.textPrimary)
                    Spacer()
                    if !isMandatory {
                        Button(action: onDismiss) {
                            Image(systemName: "xmark")
                                .foregroundColor(colors.textSecondary)
                        }
                        .disabled(isLoading)
                    }
                }

                Text(strings.enterNameDesc)
                    .font(.system(size: 13))
                    .foregroundColor(colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                TextField(strings.usernameHint, text: Binding(
                    get: { inputName },
                    set: { inputName = String($0.prefix(16)) }
                ))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(14)
                .background(colors.surfaceVariant)
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(isValidFormat ? Color.green : Color.blue.opacity(0.6), lineWidth: 1.5)
                )
                .disabled(isLoading)

                if let err = errorMessage {
                    HStack(spacing: 6) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                        Text(err)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.red)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                } else if isTooShort {
                    Text(strings.usernameTooShort)
                        .font(.system(size: 12))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else if hasInvalidChar {
                    Text("Letters, numbers, and underscore only")
                        .font(.system(size: 12))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else if isValidFormat {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Valid username format (ready to reserve)")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.green)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button(action: {
                    if isValidFormat && !isLoading {
                        onConfirm(trimmed)
                    }
                }) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text(strings.confirm)
                                .font(.system(size: 16, weight: .bold))
                        }
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(isValidFormat ? Color(red: 0.13, green: 0.77, blue: 0.37) : Color.gray.opacity(0.45))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(!isValidFormat || isLoading)
            }
            .padding(24)
            .background(colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(radius: 20)
            .padding(.horizontal, 28)
        }
    }
}

// MARK: - Leaderboard Dialog
public struct LeaderboardDialogView: View {
    public let entries: [LeaderboardEntry]
    public let currentUsername: String
    public let colors: GameColorScheme
    public let strings: AppStrings
    public let onDismiss: () -> Void

    public var body: some View {
        ZStack {
            Color.black.opacity(0.68)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(spacing: 12) {
                HStack {
                    HStack(spacing: 8) {
                        Text("🏆").font(.system(size: 22))
                        Text(strings.leaderboard.uppercased())
                            .font(.system(size: 20, weight: .heavy))
                            .foregroundColor(colors.textPrimary)
                    }
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colors.textSecondary)
                    }
                }

                Text("Real-time Top 50 Global High Scores")
                    .font(.system(size: 12))
                    .foregroundColor(colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Header Row
                HStack {
                    Text(strings.rank).frame(width: 44, alignment: .leading)
                    Text(strings.player).frame(maxWidth: .infinity, alignment: .leading)
                    Text("Lv").frame(width: 36, alignment: .center)
                    Text(strings.scoreLabel).frame(width: 75, alignment: .trailing)
                }
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(colors.textSecondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(colors.surfaceVariant.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                ScrollView {
                    LazyVStack(spacing: 6) {
                        ForEach(entries) { entry in
                            let isMe = entry.isCurrentUser || entry.playerName.caseInsensitiveCompare(currentUsername) == .orderedSame
                            HStack {
                                Text(entry.rank <= 3 ? ["🥇", "🥈", "🥉"][entry.rank - 1] : "#\(entry.rank)")
                                    .font(.system(size: entry.rank <= 3 ? 16 : 13, weight: .bold))
                                    .frame(width: 44, alignment: .leading)

                                Text(entry.playerName + (isMe ? " (You)" : ""))
                                    .font(.system(size: 14, weight: isMe ? .bold : .medium))
                                    .foregroundColor(isMe ? Color(red: 0.06, green: 0.73, blue: 0.51) : colors.textPrimary)
                                    .lineLimit(1)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                Text("\(entry.levelsCleared)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(colors.textSecondary)
                                    .frame(width: 36, alignment: .center)

                                Text(entry.formattedScore)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(Color(red: 0.96, green: 0.62, blue: 0.04))
                                    .frame(width: 75, alignment: .trailing)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(isMe ? Color(red: 0.06, green: 0.73, blue: 0.51).opacity(0.14) : colors.surfaceVariant.opacity(0.35))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(isMe ? Color(red: 0.06, green: 0.73, blue: 0.51) : Color.clear, lineWidth: 1.5)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
            }
            .padding(18)
            .frame(maxWidth: .infinity, maxHeight: 560)
            .background(colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(radius: 20)
            .padding(.horizontal, 18)
        }
    }
}

// MARK: - Shop Dialog
public struct ShopDialogView: View {
    public let coins: Int
    public let colors: GameColorScheme
    public let strings: AppStrings
    public let onBuyBooster: (String) -> Void
    public let onClaimFreeCoins: () -> Void
    public let onDismiss: () -> Void

    public var body: some View {
        ZStack {
            Color.black.opacity(0.68)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(spacing: 14) {
                HStack {
                    Text("🛒 \(strings.shop.uppercased())")
                        .font(.system(size: 20, weight: .heavy))
                        .foregroundColor(colors.textPrimary)
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colors.textSecondary)
                    }
                }

                HStack {
                    Text(strings.coins)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(colors.textSecondary)
                    Spacer()
                    Text("🪙 \(coins)")
                        .font(.system(size: 20, weight: .black))
                        .foregroundColor(Color(red: 0.96, green: 0.62, blue: 0.04))
                }
                .padding(14)
                .background(colors.surfaceVariant)
                .clipShape(RoundedRectangle(cornerRadius: 14))

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("🎁 \(strings.freeCoins)")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(Color(red: 0.13, green: 0.77, blue: 0.37))
                        Text("Claim +50 Coins")
                            .font(.system(size: 12))
                            .foregroundColor(colors.textSecondary)
                    }
                    Spacer()
                    Button(action: onClaimFreeCoins) {
                        Text("+50 🪙")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Color(red: 0.13, green: 0.77, blue: 0.37))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(14)
                .background(Color(red: 0.13, green: 0.77, blue: 0.37).opacity(0.14))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color(red: 0.13, green: 0.77, blue: 0.37).opacity(0.5), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 14))

                ShopBoosterRow(
                    icon: "lightbulb.fill",
                    title: "\(strings.boosterHint) x3",
                    desc: "Highlight the next correct snake",
                    cost: 50,
                    canAfford: coins >= 50,
                    colors: colors,
                    onBuy: { onBuyBooster("HINT") }
                )

                ShopBoosterRow(
                    icon: "eye.fill",
                    title: "\(strings.boosterGridVision) x3",
                    desc: "Reveal escape paths for all snakes",
                    cost: 50,
                    canAfford: coins >= 50,
                    colors: colors,
                    onBuy: { onBuyBooster("GRID_VISION") }
                )
            }
            .padding(20)
            .background(colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(radius: 20)
            .padding(.horizontal, 22)
        }
    }
}

private struct ShopBoosterRow: View {
    let icon: String
    let title: String
    let desc: String
    let cost: Int
    let canAfford: Bool
    let colors: GameColorScheme
    let onBuy: () -> Void

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0.22, green: 0.74, blue: 0.97))
                .frame(width: 40, height: 40)
                .background(Color(red: 0.22, green: 0.74, blue: 0.97).opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(colors.textPrimary)
                Text(desc)
                    .font(.system(size: 11))
                    .foregroundColor(colors.textSecondary)
            }

            Spacer()

            Button(action: onBuy) {
                Text("\(cost) 🪙")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(canAfford ? Color.blue : Color.gray.opacity(0.45))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .disabled(!canAfford)
        }
        .padding(12)
        .background(colors.surfaceVariant.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
