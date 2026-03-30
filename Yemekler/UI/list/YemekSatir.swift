//
//  YemekSatir.swift
//  Yemekler
//
//  Created by Rabia Lafcı on 29.03.2026.
//

import SwiftUI

struct YemekSatir: View {
    
    var yemek = Yemekler()
    
    var body: some View {
        HStack{
            AsyncImage(url: URL(string: "http://kasimadalan.pe.hu/yemekler/resimler/\(yemek.yemek_adi!)")){ image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }.frame(width: 100,height: 100)
            
            VStack(alignment: .leading , spacing: 30){
                Text(yemek.yemek_adi!)
                Text("\(yemek.yemek_fiyat!) ₺").foregroundColor(.blue)
            }
        }
    }
}

#Preview {
    YemekSatir()
}
