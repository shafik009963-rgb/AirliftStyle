import SwiftUI

struct Feature: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
}

struct ContentView: View {
    @AppStorage("enabledFeatures") private var enabledFeatures = ""
    @State private var selectedTab = 0

    private let features = [
        Feature(title: "DRAG ANTENNA", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "NECK ANTENNA", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "BODY ANTENNA", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "CHAMS LOCATION", subtitle: "Must need to download character & dress"),
        Feature(title: "AIM DRAG", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "AIM NECK", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "AIM BODY", subtitle: "Safe - inject on 40% & button off on lobby"),
        Feature(title: "BODY SAFE V2", subtitle: "Safe - inject on 40% & button off on lobby")
    ]

    private var enabled: Set<String> {
        Set(enabledFeatures.split(separator: "|").map(String.init))
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.045, blue: 0.065).ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    Text("AiRLIFT").font(.largeTitle.bold())
                    Spacer()
                }.padding()

                if selectedTab == 0 {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(features) { feature in
                                let isOn = enabled.contains(feature.title)
                                Toggle(isOn: Binding(
                                    get: { isOn },
                                    set: { value in
                                        var values = enabled
                                        if value { values.insert(feature.title) }
                                        else { values.remove(feature.title) }
                                        enabledFeatures = values.sorted().joined(separator: "|")
                                    }
                                )) {
                                    VStack(alignment: .leading) {
                                        Text(feature.title).bold()
                                        Text(feature.subtitle).font(.caption)
                                    }
                                }
                                .padding()
                                .background(Color.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                        }.padding()
                    }
                } else {
                    Text("Account").foregroundStyle(.white)
                }

                HStack {
                    Button("Functions") { selectedTab = 0 }
                    Spacer()
                    Button("Account") { selectedTab = 1 }
                }.padding()
            }.foregroundStyle(.white)
        }.preferredColorScheme(.dark)
    }
}
