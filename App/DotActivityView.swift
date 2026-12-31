import SwiftUI
import DotChatCore

struct DotActivityView: View {
    let activity: DotActivity
    let dotName: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 8) {
            if reduceMotion { Image(systemName: "ellipsis").frame(width: 12) }
            else { ProgressView().controlSize(.mini).frame(width: 12) }
            if let emoji = activity.emoji { Text(emoji).accessibilityHidden(true) }
            Text(activity.label(dotName: dotName)).font(.caption).lineLimit(1)
                .help(activity.label(dotName: dotName))
        }
        .foregroundStyle(.secondary)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(activity.label(dotName: dotName))
        .accessibilityIdentifier("dotActivity")
    }
}
