//
//  ContentView.swift
//  Final
//
//  Created by Jeffrey Hu on 4/14/26.
//

import SwiftUI
import FoundationModels

struct ContentView: View {
    @State var selectedColor = Color.white
    @State var setting = false
    @State var histOpen = false
    @State var textSize:CGFloat = 24
    @State var history:[History] = []
    @State var prompt = ""
    @State var response = ""
    @State var model = SystemLanguageModel.default
    @State var session = LanguageModelSession(tools: [CatDatabaseTool()])
    var body: some View {
        ZStack{
            selectedColor.ignoresSafeArea()
            VStack {
                HStack {
                    Spacer() // Pushes button to the right
                    Button("", systemImage: "gearshape.fill") {setting = true}
                    Button("", systemImage: "clock.arrow.circlepath") {histOpen = true}
                }
                HStack{
                    Text("CatGPT").font(.title).bold()
                    Image("CatGPT").resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                    
                }
                
                HStack{
                    TextField("Enter prompt", text: $prompt, axis: .vertical)
                    
                    Button("", systemImage: "paperplane.fill"){
                        Task{
                            //response = "ha"
                            do{
                                response = try await session.respond(to: prompt).content
                            } catch let error as LanguageModelSession.ToolCallError {
                                print(error.tool.name)
                                
                            }
                            history.append(History(question: prompt, answer: response))
                        }
                    }.disabled(session.isResponding)
                    
                    
                }.padding().background(Color.white)
                ScrollView{
                    Text("\(response)").font(.system(size: textSize)).padding()
                }
                
                
                
                
                
                
            }
            .onAppear(){
                switch model.availability {
                case .available:
                    response = "Model ready! \n(If error occurs, make sure Apple Intelligence is enabled in deice settings)";
                case .unavailable(.deviceNotEligible):
                    response = "Device not eligible";
                case .unavailable(.appleIntelligenceNotEnabled):
                    response = "Enable Apple Intelligence in settings";
                case .unavailable(.modelNotReady):
                    response = "Model not ready";
                case .unavailable(let other):
                    response = "Model cooked (unkown error)";
                }
            }
            .padding()
            .sheet(isPresented: $setting){
                VStack{
                    HStack {
                        Spacer() // Pushes button to the right
                        Button("Back") {setting = false}
                    }
                    Spacer()
                    Text("Text Size").font(.system(size: textSize))
                    Slider(value: $textSize,in: 1...50,step:1, minimumValueLabel: Text("1"), maximumValueLabel: Text("50"), label: {Text("Text Size")}).padding()
                    
                    
                    // Preview of selected color
                    RoundedRectangle(cornerRadius: 10)
                        .fill(selectedColor)
                        .frame(height: 100)
                    ColorPicker("Background Color", selection: $selectedColor)
                    Spacer()
                }.padding()
                
            }
            .sheet(isPresented: $histOpen){
                VStack{
                    HStack {
                        Spacer() // Pushes button to the right
                        Button("Back") {histOpen = false}
                    }
                    Text("History:")
                    ScrollView{
                        ForEach(history) {hist in
                            HistoryView(hist:hist)
                        }
                        Spacer()
                        
                    }.padding()
                    
                }.padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
