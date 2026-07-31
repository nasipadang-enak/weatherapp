//
//  ContentView.swift
//  swftcomponents
//
//  Created by Rafli Ramadhan on 13/07/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var name = ""
    @State private var idStudent = ""
    @State private var email = ""
    @FocusState private var focus: FormFieldFocus?
    var body: some View {
        
        VStack{
            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onSubmit {
                    focus = .nim
                }
                .focused($focus, equals: .fullname)
            
            
            TextField("ID Student", text: $idStudent)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onSubmit {
                    focus = .emailstudent
                }
                .focused($focus, equals: .nim)
            
            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onSubmit {
                    focus = .buttonTekan
                }
                .focused($focus, equals: .emailstudent)
            
            
            Button(action: {
                //code
                print("Nama saya adalah: ", name)
                print("NIM saya adalah: ", idStudent)
                print("E-Mail saya adalah: ", email)
            }, label: {
                Image(systemName: "square.and.arrow.up")
                Text("Upload")
            })
            .buttonStyle(.bordered)
            .focused($focus, equals: .buttonTekan)
            
        }
        .onAppear{
            focus = .fullname
        }
        
    }
    
    
    enum FormFieldFocus: Hashable{
        case fullname , nim, emailstudent, buttonTekan
        
    }
}

#Preview {
    ContentView()
}
