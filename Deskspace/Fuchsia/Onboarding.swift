import SwiftUI

struct Onboarding: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("IsNewUser") var NewUser: Bool = false
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Image("fuchsia_flower")
                .resizable()
                .frame(width: 80, height: 80)
            Text("Welcome to Fuchsia")
                .font(.largeTitle)
            Text("Would you like to view the onboarding?")
                .font(.body)
                .foregroundStyle(.secondary)
            VStack(spacing: 10) {
                Button {
                    NSWorkspace.shared.open(URL(string: "https://github.com/TopMyster/Fuchsia/blob/main/Onboarding.md")!)
                    dismiss()
                    NewUser = false
                } label: {
                    Text("Yes, take me there")
                }
                .buttonStyle(.borderless)
                .fontWeight(.semibold)
                .padding(.horizontal, 15)
                .padding(.vertical, 10)
                .glassEffect(
                    .regular.tint(
                        Color(red: 0xD5 / 255.0, green: 0x37 / 255.0, blue: 0x61 / 255.0)
                    )
                )
                .foregroundStyle(.white)
                
                Button {
                    dismiss()
                    NewUser = false
                } label: {
                    Text("No, thank you")
                        .padding(.horizontal, 15)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.borderless)
            }
            .padding(15)
            
        }
        .padding(20)
    }
}
