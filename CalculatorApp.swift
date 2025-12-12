import SwiftUI

@main
struct CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {

    @State private var display = "0"
    @State private var first: Double = 0
    @State private var op = ""

    let keys = [
        ["7","8","9","/"],
        ["4","5","6","x"],
        ["1","2","3","-"],
        ["0","C","=","+"]
    ]

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Text(display)
                .font(.system(size: 60))
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding()

            ForEach(keys, id: \.self) { row in
                HStack {
                    ForEach(row, id: \.self) { key in
                        Button(key) { press(key) }
                            .frame(width: 80, height: 80)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(16)
                            .font(.system(size: 28))
                    }
                }
            }

            Spacer()
        }
        .padding()
    }

    func press(_ k: String) {
        switch k {
        case "0"..."9":
            display = display == "0" ? k : display + k
        case "+","-","x","/":
            first = Double(display) ?? 0
            op = k
            display = "0"
        case "=":
            let second = Double(display) ?? 0
            switch op {
            case "+": display = "\(first + second)"
            case "-": display = "\(first - second)"
            case "x": display = "\(first * second)"
            case "/": display = second == 0 ? "Hata" : "\(first / second)"
            default: break
            }
        case "C":
            display = "0"
            first = 0
            op = ""
        default: break
        }
    }
}
