import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query var workflows: [Workflow]
    @State var CreatingFlow: Bool = false
    @State var CurrFlow: UUID = UUID()
    @State var isHoveredFlow: Bool = false
    @State var CurrHoveredFlow: UUID? = nil
    @AppStorage("IsNewUser") var NewUser: Bool = true
    var body: some View {
        NavigationSplitView(sidebar: {
            HStack {
                Button {
                    withAnimation(.spring) {
                        CreatingFlow = true
                    }
                } label: {
                    Image(systemName: "plus")
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                        .foregroundStyle(
                            Color(red: 0xD5 / 255.0, green: 0x37 / 255.0, blue: 0x61 / 255.0)
                        )
                }
                .buttonStyle(.borderless)
                .glassEffect(CreatingFlow ? .regular : .identity)
                .sensoryFeedback(.alignment, trigger: CreatingFlow)
                
                Button {
                    withAnimation(.spring) {
                        CreatingFlow = false
                    }
                } label: {
                    Image(systemName: "play.fill")
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                        .foregroundStyle(
                            Color(red: 0xD5 / 255.0, green: 0x37 / 255.0, blue: 0x61 / 255.0)
                        )
                }
                .buttonStyle(.borderless)
                .glassEffect(!CreatingFlow ? .regular : .identity)
            }
            List {
                ForEach(workflows) { flow in
                    HStack {
                        Button {
                            withAnimation {
                                CurrFlow = flow.id
                                CreatingFlow = false
                            }
                        } label: {
                            HStack {
                                Text(flow.title)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .listRowSeparator(.hidden)
                        .contextMenu {
                            Button(role: .destructive) {
                                modelContext.delete(flow)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        Button(role: .destructive) {
                            withAnimation(.spring) {
                                modelContext.delete(flow)
                            }
                        } label: {
                            withAnimation(.spring) {
                                Image(systemName: "multiply")
                            }
                        }
                        .buttonStyle(.borderless)
                        .padding(.horizontal, 15)
                        .opacity(isHoveredFlow && CurrHoveredFlow == flow.id ? 1 : 0)
                    }
                    .onHover {hover in
                        if hover {
                            CurrHoveredFlow = flow.id
                            isHoveredFlow = true
                        } else if CurrHoveredFlow == flow.id {
                            isHoveredFlow = false
                            CurrHoveredFlow = nil
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(flow.id == CurrFlow && !CreatingFlow ? .gray.opacity(0.2) : Color.clear)
                    )
                }
            }
            .navigationSplitViewColumnWidth(min: 200, ideal: 250, max: 350)
        }, detail: {
            let curr = workflows.first(where: { $0.id == CurrFlow })
            if CreatingFlow {
                CreatingWorkflow(CreatingFlow: $CreatingFlow, CurrFlow: $CurrFlow)
            } else {
                RunWorkFlow(CurrFlow: $CurrFlow)
                    .navigationTitle((curr != nil) ? curr!.title : "Fuchsia")
            }
        })
        .sheet(isPresented: $NewUser, content: {
            Onboarding()
                .frame(width: 350, height: 400)
        })
        .onAppear {
            if let firstTab = workflows.first {
                CurrFlow = firstTab.id
            }
        }
    }
}
