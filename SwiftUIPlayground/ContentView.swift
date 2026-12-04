//
//  ContentView.swift
//  SwiftUIPlayground
//
//  Created by Paulina Mellado Mateos on 23/11/26.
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
            LikeButtonView(isLiked: $isLiked)
            Text(isLiked ? "1 like" : "0 likes")
        }
        .padding()
        
    }
}

#Preview {
    PerfilView()
}
