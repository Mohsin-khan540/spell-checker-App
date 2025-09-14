//
//  ContentView.swift
//  spellChecker
//
//  Created by Mohsin khan on 02/08/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var userInput = ""
    @State private var resultMessage = ""
    @State private var didspellingChecked = false
    
    var body: some View {
        NavigationStack{
            VStack{
                
                List{
                    Section{
                        TextField("Enter word" , text: $userInput)
                    }
                    
                    Section{
           if didspellingChecked{
            withAnimation {
            Label(resultMessage, systemImage: resultMessage.contains("correct") ? "checkmark.seal.fill" : "xmark.seal.fill")
            .foregroundStyle(resultMessage.contains("correct") ? .green : .red)
            }
        }
                        
                        
    }
                    
                    Section{
                        Button("Check spelling"){
                           checkSpelling()
                        }
                        .buttonStyle(.borderedProminent)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.vertical, 10)
                    }
                    .listRowInsets(EdgeInsets()) // ✅ No extra padding
                    .listRowBackground(Color.clear)
                }
                .scrollContentBackground(.hidden) // ✅ hides default background
                        .background(Color.clear)
                
            }
            .background(
                LinearGradient(colors: [.green,.gray,.blue,.gray], startPoint: .top, endPoint: .bottom)
            )
            
            
            .navigationTitle("Spell Checker")
            .toolbar{
                Button("Reset"){
                    userInput = ""
                    resultMessage = ""
                    didspellingChecked = false
                }
                .foregroundStyle(.white)
            }
        }
    }
    func checkSpelling(){
        didspellingChecked = true
        if userInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                resultMessage = "Please enter a word"
                return
            }
        
        let onlyLetters = userInput.allSatisfy { $0.isLetter }

           if !onlyLetters {
               resultMessage = "number not allowed"
               return
           }
        
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: userInput.utf16.count)
        let misspelled = checker.rangeOfMisspelledWord(in: userInput, range: range, startingAt: 0, wrap: false, language: "en")
        
        if misspelled.location == NSNotFound {
            resultMessage = "\(userInput) is absolutely correct!"
        }else{
            resultMessage = "\(userInput) has a spelling mistake"
        }
    }
}

#Preview {
    ContentView()
}
