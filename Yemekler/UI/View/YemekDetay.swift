//
//  YemekDetay.swift
//  Yemekler
//
//  Created by Rabia Lafcı on 29.03.2026.
//

import SwiftUI

struct YemekDetay: View {
    
    var yemek = Yemekler()

    var body: some View {

        
        VStack(spacing: 100){
            
            AsyncImage(url: URL(string: "http://kasimadalan.pe.hu/yemekler/resimler/\(yemek.yemek_adi!)")){ image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            
            Text("\(yemek.yemek_fiyat!) ₺").font(.system(size: 50)).foregroundColor(.blue)
            
            
            Button("Sipariş Ver"){
                print("\(yemek.yemek_adi!) sipariş verildi")
            }
            .foregroundColor(.white)
            .frame(width: 250,height: 50)
            .background(.blue)
            .cornerRadius(10)
            
            
        }.navigationTitle(yemek.yemek_adi!)
    }
}

#Preview {
    YemekDetay()
}
