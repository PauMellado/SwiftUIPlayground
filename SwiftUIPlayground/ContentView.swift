//
//  ContentView.swift
//  SwiftUIPlayground
//
//  Created by Sergio Martin Galán Medina on 23/11/26.
//

import SwiftUI

struct PerfilView: View {
    @State private var isLiked: Bool = false
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
            
            Text("Paulina Mellado")
                .font(.title)
                .fontWeight(.bold)
            Text("iOS Software Engineer")
                .foregroundStyle(.secondary)
            Button ("Editar Perfil") {
                
            }
            .buttonStyle(.borderedProminent)
            Button {
                isLiked.toggle()
            } label: {
                HStack {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundStyle(isLiked ? .red : .gray)
                    Text(isLiked ? "Quitar Like" : "Dar Like")
                        .foregroundStyle(.primary)
                }
            }
            Text(isLiked ? "1 like" : "0 likes")
        }
        .padding()
        
    }
}

#Preview {
    PerfilView()
}
