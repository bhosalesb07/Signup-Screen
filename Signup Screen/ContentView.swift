//
//  ContentView.swift
//  Signup Screen
//
//  Created by Mac on 15/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var userName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    @State private var showUsernameError: Bool = false
    @State private var showEmailError: Bool = false
    @State private var showPasswordError: Bool = false
    
    var body: some View {
        ZStack{
           // Color.primaryTheme
            Color.gray
                .ignoresSafeArea()
            VStack (alignment: .leading,spacing: 15){
                Text("Sign Up")
                    .font(.system(size: 30,weight: .heavy))
                    .foregroundColor(.white)
                Text("User name")
                    .font(.system(size: 15,weight: .bold))
                    .foregroundColor(.white)
                TextField("User name", text: $userName)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                if showUsernameError{
                    Text("User name is required!")
                        .foregroundColor(.red)
                        .font(.system(size: 14,weight: .semibold))
                }
                Text("Email")
                    .font(.system(size: 15,weight: .bold))
                    .foregroundColor(.white)
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            
                if showEmailError == true{
                    Text("Email is required!")
                        .foregroundColor(.red)
                        .font(.system(size: 14,weight: .semibold))
                }
                Text("Password")
                    .font(.system(size: 15,weight: .bold))
                    .foregroundColor(.white)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                if showPasswordError == true{
                    Text("Password is required!")
                        .foregroundColor(.red)
                        .font(.system(size: 14,weight: .semibold))
                }
                
                Button {
                    
                    
                    showUsernameError = false
                    showEmailError = false
                    showPasswordError = false
                    
                    guard !userName.isEmpty else{
                        showUsernameError = true
                        return
                    }
                    guard !email.isEmpty else{
                        showEmailError = true
                        return
                    }
                    guard !password.isEmpty else{
                        showPasswordError = true
                        return
                    }
                    userName = ""
                    email = ""
                    password = ""
                    showAlert = true
                } label: {
                    Text("Submit")
                        .font(.system(size: 16,weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth:.infinity)
                        .frame(height:45)
                }
                .background(.black)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.top)

                Spacer()
            }
            .padding()
        }
        .alert("Sign Up completed!", isPresented: $showAlert) {
            Button {
                
            } label: {
                Text("Ok")
            }

        } message: {
           Text("Thanks for signin up!")
        }

    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
