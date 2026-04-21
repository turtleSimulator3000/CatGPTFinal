//
//  HistoryView.swift
//  Final
//
//  Created by Jeffrey Hu on 4/21/26.
//

import SwiftUI

struct History: Identifiable{
    var question: String
    var answer: String
    var id = UUID()
}

struct HistoryView: View {
    @State var hist: History
    var body: some View {
        VStack{
            Text("Q: " + hist.question)
            Text("A: " + hist.answer)
        }
    }
}

#Preview {
    HistoryView(hist: History(question:"Q", answer: "A"))
}
